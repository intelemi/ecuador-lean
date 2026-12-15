import LeyesEc.Instituciones

/-!
# LeyesEc.Estado.GrafoEstatal — Motor Formal del Grafo Bitemporal de 7 Relaciones (Pilar 2)

Especificación formal pura en Lean 4.36.0 (sin Mathlib) sobre el grafo tipado bitemporal
del Sector Público ecuatoriano (Art. 225 CRE, Art. 226 CRE, Arts. 261–267 CRE, COOTAD, LOEP):

1. Aristas bitemporales enriquecidas con `fuenteNormativa` explícita y `vigencia` para las
   7 relaciones institucionales diferenciadas (`adscripcion`, `competencia`, `delegacion`,
   `control`, `coordinacion`, `jurisdiccion`, `sucesion`).
2. Principio de legalidad (Art. 226 CRE): ninguna institución puede ejercer competencias sin
   atribución constitucional o legal vigente en `(fechaValidez, fechaConocimiento)`.
3. Detectores formales sobre el catálogo del Estado:
   - Duplicidades funcionales (dos titulares distintos reclamando exclusividad simultánea).
   - Vacíos de competencia (dominio sin titular activo o asignado a entidad extinta sin subrogación).
   - Choques entre Ministerios, Empresas Públicas (LOEP) y GADs (invasión de exclusividad
     Art. 263/Art. 264 o potestad normativa/tributaria prohibida para Empresas Públicas).
   - Cadenas de delegación inválidas (auto-delegación, delegación sin titularidad originaria,
     subdelegación en cadena no autorizada, delegación a entidad extinta o ciclos).
4. Integridad territorial DPA (Art. 242 CRE + Ley Reformatoria La Concordia 2013):
   consistencia entre catálogo registral MEF eSIGEF e INEC DPA (`23/2302` vs. `08/0808`).

Nota arquitectónica: el catálogo masivo oficial (`3.140` entidades eSIGEF, `557` GOB.EC,
DPA INEC 2026 completo) reside fuera de `.lean` en `datos/estado/` y se audita contra
estas reglas con Z3 5.5.0 y `scripts/auditar_fase7c_z3.py`.
-/

namespace LeyesEc.Estado.GrafoEstatal

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

/-- Arista bitemporal del grafo estatal de 7 relaciones con trazabilidad normativa explícita. -/
structure AristaEstatalNormada where
  origen : String
  destino : String
  relacion : TipoRelacionEstatal
  fuenteNormativa : String
  vigencia : IntervaloBitemporal
  deriving DecidableEq, Repr, BEq

/-- Dominio material de competencia estatal para análisis de exclusividad, duplicidad y vacíos. -/
inductive DominioCompetenciaEstatal where
  | usoGestionSuelo
  | vialidadEstatal
  | vialidadProvincialRural
  | vialidadUrbana
  | aguaPotableAlcantarillado
  | transitoTransporteCantonal
  | gestionAmbientalProvincial
  | politicaTributariaNacional
  | saludPublicaNacional
  | viviendaPoliticaNacional
  | controlFiscalExterno
  | registroPropiedadCantonal
  deriving DecidableEq, Repr, BEq

/-- Nivel territorial titular constitucional exclusivo por dominio (Arts. 261, 263, 264, 211 CRE). -/
def nivelConstitucionalExclusivo : DominioCompetenciaEstatal → NivelCompetencia
  | .usoGestionSuelo => .cantonalExclusiva
  | .vialidadEstatal => .centralExclusiva
  | .vialidadProvincialRural => .provincialExclusiva
  | .vialidadUrbana => .cantonalExclusiva
  | .aguaPotableAlcantarillado => .cantonalExclusiva
  | .transitoTransporteCantonal => .cantonalExclusiva
  | .gestionAmbientalProvincial => .provincialExclusiva
  | .politicaTributariaNacional => .centralExclusiva
  | .saludPublicaNacional => .centralExclusiva
  | .viviendaPoliticaNacional => .centralExclusiva
  | .controlFiscalExterno => .autonomiaConstitucional
  | .registroPropiedadCantonal => .cantonalExclusiva

/-- Tipo de acto o atribución ejercida por una institución sobre un dominio y territorio DPA. -/
structure AtribucionCompetencial where
  entidadId : String
  tipoEntidad : TipoInstitucion
  nivelEntidad : NivelCompetencia
  dominio : DominioCompetenciaEstatal
  territorioDPA : String
  esExclusiva : Bool
  tieneBaseLegalArt226 : Bool
  fuenteNormativa : String
  vigencia : IntervaloBitemporal
  deriving DecidableEq, Repr, BEq

/-- Verifica si una atribución está activa en `(fv, fc)` y cumple Art. 226 CRE (legalidad). -/
def atribucionValidaArt226 (a : AtribucionCompetencial) (fv fc : Nat) : Bool :=
  a.tieneBaseLegalArt226 &&
  !a.fuenteNormativa.isEmpty &&
  activoBitemporalEn a.vigencia fv fc

/-- Verifica si una arista del grafo de 7 relaciones está activa y normada en `(fv, fc)`. -/
def aristaActivaNormadaEn (e : AristaEstatalNormada) (fv fc : Nat) : Bool :=
  !e.fuenteNormativa.isEmpty &&
  activoBitemporalEn e.vigencia fv fc

/-- Verifica si dos intervalos de validez temporal se solapan. -/
def validezSolapada (a b : IntervaloBitemporal) : Bool :=
  let aAntesDeB := match a.validezHasta with
    | some ah => ah < b.validezDesde
    | none => false
  let bAntesDeA := match b.validezHasta with
    | some bh => bh < a.validezDesde
    | none => false
  !(aAntesDeB || bAntesDeA)

/-- Detecta **duplicidad funcional**: existen dos atribuciones distintas, activas en `(fv, fc)`,
    sobre el mismo dominio y territorio DPA, donde al menos una reclama carácter exclusivo. -/
def detectarDuplicidadFuncional (atrs : List AtribucionCompetencial)
    (dom : DominioCompetenciaEstatal) (dpa : String) (fv fc : Nat) : Bool :=
  let activas := atrs.filter fun a =>
    a.dominio == dom && a.territorioDPA == dpa && activoBitemporalEn a.vigencia fv fc
  activas.any fun a =>
    activas.any fun b =>
      a.entidadId != b.entidadId && (a.esExclusiva || b.esExclusiva)

/-- Detecta **vacío de competencia**: ningún titular legalmente habilitado (Art. 226 CRE,
    no extinto y del nivel constitucional competente) cubre `(dom, dpa)` en `(fv, fc)`. -/
def detectarVacioCompetencia (atrs : List AtribucionCompetencial)
    (dom : DominioCompetenciaEstatal) (dpa : String) (fv fc : Nat) : Bool :=
  let nivelReq := nivelConstitucionalExclusivo dom
  !(atrs.any fun a =>
    a.dominio == dom &&
    a.territorioDPA == dpa &&
    a.tipoEntidad != .entidadExtinta &&
    a.nivelEntidad == nivelReq &&
    atribucionValidaArt226 a fv fc)

/-- Clasificación formal de choque interinstitucional entre Ministerios, Empresas Públicas y GADs. -/
inductive TipoChoqueInterinstitucional where
  | sinChoque
  | faltaBaseLegalArt226
  | invasionExclusividadMunicipalArt264
  | invasionExclusividadProvincialArt263
  | invasionExclusividadEstatalArt261
  | invasionAutonomiaConstitucional
  | empresaPublicaExcedeLOEP
  | entidadExtintaActuando
  deriving DecidableEq, Repr, BEq

/-- Evalúa si una atribución concreta genera un choque constitucional o legal.
    - Art. 226 CRE: exige base legal expresa.
    - Art. 315 CRE / LOEP: una Empresa Pública NO es titular normativa/tributaria originaria
      ni puede ejercer exclusividad territorial autónoma (opera por delegación de su ente creador).
    - Arts. 261, 263 y 264 CRE: nadie puede invadir competencias exclusivas de otro nivel. -/
def evaluarChoqueAtribucion (a : AtribucionCompetencial) (fv fc : Nat) :
    TipoChoqueInterinstitucional :=
  if a.tipoEntidad == .entidadExtinta then
    .entidadExtintaActuando
  else if !atribucionValidaArt226 a fv fc then
    .faltaBaseLegalArt226
  else if (a.tipoEntidad == .empresaPublicaEjecutiva ||
           a.tipoEntidad == .empresaPublicaGAD ||
           a.tipoEntidad == .empresaPublicaUniversitaria) && a.esExclusiva then
    .empresaPublicaExcedeLOEP
  else
    let nivelReq := nivelConstitucionalExclusivo a.dominio
    if a.nivelEntidad == nivelReq then
      .sinChoque
    else
      match nivelReq with
      | .cantonalExclusiva => .invasionExclusividadMunicipalArt264
      | .provincialExclusiva => .invasionExclusividadProvincialArt263
      | .centralExclusiva => .invasionExclusividadEstatalArt261
      | .autonomiaConstitucional => .invasionAutonomiaConstitucional
      | _ => .faltaBaseLegalArt226

/-- Paso de delegación administrativa o de gestión operativa (Art. 226 CRE, COA Arts. 69–72, LOEP). -/
structure PasoDelegacion where
  delegante : String
  delegatario : String
  dominio : DominioCompetenciaEstatal
  deleganteEsTitularOriginario : Bool
  deleganteActivo : Bool := true
  autorizaSubdelegacion : Bool
  delegatarioActivo : Bool
  fuenteNormativa : String
  vigencia : IntervaloBitemporal
  deriving DecidableEq, Repr, BEq

/-- Verifica que una cadena de delegación sea jurídicamente válida en `(fv, fc)`:
    1. No vacía y todo paso activo con base normativa y delegante/delegatario activos (no extintos).
    2. Ningún paso se auto-delega (`delegante != delegatario`).
    3. El primer delegante debe ser titular originario de la competencia.
    4. Continuidad exacta (`paso[i].delegatario == paso[i+1].delegante`), mismo dominio y sin ciclos.
    5. Toda subdelegación (paso 2 en adelante) requiere autorización expresa del órgano titular
       originario (COA Art. 72 num. 2: prohibición de delegar competencias ejercidas por delegación
       salvo autorización expresa del titular). -/
def validarCadenaAux : List PasoDelegacion → List String → DominioCompetenciaEstatal → Bool → Nat → Nat → Bool
  | [], _, _, _, _, _ => true
  | p :: ps, visitados, dom, titularAutorizaSubdeleg, fv, fc =>
    p.dominio == dom &&
    p.delegante != p.delegatario &&
    p.deleganteActivo &&
    p.delegatarioActivo &&
    !p.fuenteNormativa.isEmpty &&
    activoBitemporalEn p.vigencia fv fc &&
    titularAutorizaSubdeleg &&
    !(visitados.contains p.delegatario) &&
    match ps with
    | [] => true
    | q :: _ =>
      p.delegatario == q.delegante &&
      validarCadenaAux ps (p.delegatario :: visitados) dom (titularAutorizaSubdeleg && p.autorizaSubdelegacion) fv fc

def cadenaDelegacionValida (cadena : List PasoDelegacion) (fv fc : Nat) : Bool :=
  match cadena with
  | [] => false
  | p :: ps =>
    p.deleganteEsTitularOriginario &&
    p.delegante != p.delegatario &&
    p.deleganteActivo &&
    p.delegatarioActivo &&
    !p.fuenteNormativa.isEmpty &&
    activoBitemporalEn p.vigencia fv fc &&
    match ps with
    | [] => true
    | q :: _ =>
      p.delegatario == q.delegante &&
      validarCadenaAux ps [p.delegatario, p.delegante] p.dominio p.autorizaSubdelegacion fv fc

/-- Registro comparativo DPA entre catálogo MEF eSIGEF e INEC Clasificador Geográfico 2026. -/
structure RegistroTerritorialDPA where
  entidadIdMEF : String
  ruc : String
  provinciaMEF : Nat
  cantonMEF : Nat
  provinciaINEC : Nat
  cantonINEC : Nat
  deriving DecidableEq, Repr, BEq

/-- Verifica consistencia exacta DPA (provincia y cantón) entre MEF eSIGEF e INEC. -/
def dpaConsistenteMEFvsINEC (r : RegistroTerritorialDPA) : Bool :=
  r.provinciaMEF == r.provinciaINEC && r.cantonMEF == r.cantonINEC

/-- Extrae el código provincial (2 primeros dígitos) del RUC del registro y verifica si
    coincide con la provincia declarada en MEF eSIGEF (detecta discordancia interna RUC vs. eSIGEF). -/
def prefijoProvincialRUC (ruc : String) : Option Nat :=
  match ruc.toList with
  | d1 :: d2 :: _ =>
    if d1.isDigit && d2.isDigit then
      some ((d1.toNat - '0'.toNat) * 10 + (d2.toNat - '0'.toNat))
    else
      none
  | _ => none

def rucCoincideConProvinciaMEF (r : RegistroTerritorialDPA) : Bool :=
  match prefijoProvincialRUC r.ruc with
  | some p => p == r.provinciaMEF
  | none => false

-- ============================================================================
-- Teoremas formales del Pilar 2 (kernel Lean 4.36.0)
-- ============================================================================

theorem grafo_estatal_legalidad_art226_exige_base_legal :
    ∀ (a : AtribucionCompetencial) (fv fc : Nat),
      a.tieneBaseLegalArt226 = false →
      atribucionValidaArt226 a fv fc = false := by
  intro a fv fc h
  simp [atribucionValidaArt226, h]

theorem grafo_estatal_empresa_publica_no_puede_reclamar_exclusividad :
    ∀ (a : AtribucionCompetencial) (fv fc : Nat),
      a.tipoEntidad = .empresaPublicaGAD →
      a.esExclusiva = true →
      atribucionValidaArt226 a fv fc = true →
      evaluarChoqueAtribucion a fv fc = .empresaPublicaExcedeLOEP := by
  intro a fv fc ht he hv
  unfold evaluarChoqueAtribucion
  rw [ht, he, hv]
  rfl

theorem grafo_estatal_ministerio_no_puede_invadir_uso_suelo_municipal :
    let atrInvasora : AtribucionCompetencial := {
      entidadId := "miduvi"
      tipoEntidad := .ministerioRector
      nivelEntidad := .centralExclusiva
      dominio := .usoGestionSuelo
      territorioDPA := "2301"
      esExclusiva := true
      tieneBaseLegalArt226 := true
      fuenteNormativa := "Acuerdo Ministerial hipotetico"
      vigencia := { validezDesde := 20260101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "MEF/INEC 2026" }
    }
    evaluarChoqueAtribucion atrInvasora 20261215 20261215 = .invasionExclusividadMunicipalArt264 := by
  decide +kernel

theorem grafo_estatal_municipio_no_puede_invadir_vialidad_provincial_rural :
    let atrInvasora : AtribucionCompetencial := {
      entidadId := "gad-municipal-santo-domingo"
      tipoEntidad := .gadMunicipalCantonal
      nivelEntidad := .cantonalExclusiva
      dominio := .vialidadProvincialRural
      territorioDPA := "23"
      esExclusiva := true
      tieneBaseLegalArt226 := true
      fuenteNormativa := "Ordenanza municipal hipotetica"
      vigencia := { validezDesde := 20260101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "MEF/INEC 2026" }
    }
    evaluarChoqueAtribucion atrInvasora 20261215 20261215 = .invasionExclusividadProvincialArt263 := by
  decide +kernel

theorem grafo_estatal_detecta_duplicidad_y_vacio_competencial :
    let v : IntervaloBitemporal := { validezDesde := 20260101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "MEF/INEC 2026" }
    let a1 : AtribucionCompetencial := {
      entidadId := "gad-municipal-santo-domingo"
      tipoEntidad := .gadMunicipalCantonal
      nivelEntidad := .cantonalExclusiva
      dominio := .usoGestionSuelo
      territorioDPA := "2301"
      esExclusiva := true
      tieneBaseLegalArt226 := true
      fuenteNormativa := "CRE Art. 264 num. 2"
      vigencia := v
    }
    let a2 : AtribucionCompetencial := {
      entidadId := "gad-provincial-santo-domingo-tsachilas"
      tipoEntidad := .gadProvincial
      nivelEntidad := .provincialExclusiva
      dominio := .usoGestionSuelo
      territorioDPA := "2301"
      esExclusiva := true
      tieneBaseLegalArt226 := true
      fuenteNormativa := "Resolucion provincial conflictiva"
      vigencia := v
    }
    detectarDuplicidadFuncional [a1] .usoGestionSuelo "2301" 20261215 20261215 = false ∧
    detectarDuplicidadFuncional [a1, a2] .usoGestionSuelo "2301" 20261215 20261215 = true ∧
    detectarVacioCompetencia [a1] .usoGestionSuelo "2301" 20261215 20261215 = false ∧
    detectarVacioCompetencia [a1] .vialidadEstatal "23" 20261215 20261215 = true := by
  decide +kernel

theorem grafo_estatal_cadena_delegacion_valida_vs_invalida :
    let v : IntervaloBitemporal := { validezDesde := 20260101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "MEF/INEC 2026" }
    let pasoValido : PasoDelegacion := {
      delegante := "gad-municipal-santo-domingo"
      delegatario := "ep-emapa-sd"
      dominio := .aguaPotableAlcantarillado
      deleganteEsTitularOriginario := true
      autorizaSubdelegacion := false
      delegatarioActivo := true
      fuenteNormativa := "Ordenanza creacion EPMAPA-SD / LOEP Art. 5"
      vigencia := v
    }
    let subdelegProhibida : PasoDelegacion := {
      delegante := "ep-emapa-sd"
      delegatario := "tercero-no-autorizado"
      dominio := .aguaPotableAlcantarillado
      deleganteEsTitularOriginario := false
      autorizaSubdelegacion := false
      delegatarioActivo := true
      fuenteNormativa := "Convenio interno sin ordenanza"
      vigencia := v
    }
    let ciclo : PasoDelegacion := {
      delegante := "ep-emapa-sd"
      delegatario := "gad-municipal-santo-domingo"
      dominio := .aguaPotableAlcantarillado
      deleganteEsTitularOriginario := false
      autorizaSubdelegacion := true
      delegatarioActivo := true
      fuenteNormativa := "Ciclo prohibido"
      vigencia := v
    }
    cadenaDelegacionValida [pasoValido] 20261215 20261215 = true ∧
    cadenaDelegacionValida [pasoValido, subdelegProhibida] 20261215 20261215 = false ∧
    cadenaDelegacionValida [{ pasoValido with autorizaSubdelegacion := true }, ciclo] 20261215 20261215 = false ∧
    cadenaDelegacionValida [{ pasoValido with deleganteEsTitularOriginario := false }] 20261215 20261215 = false ∧
    cadenaDelegacionValida [{ pasoValido with delegatarioActivo := false }] 20261215 20261215 = false := by
  decide +kernel

theorem grafo_estatal_anomalia_dpa_la_concordia_mef_vs_inec :
    let gadLaConcordia : RegistroTerritorialDPA := {
      entidadIdMEF := "122-795-0"
      ruc := "0860040700001"
      provinciaMEF := 8
      cantonMEF := 808
      provinciaINEC := 23
      cantonINEC := 2302
    }
    let parroquiaLaVillegas : RegistroTerritorialDPA := {
      entidadIdMEF := "123-998-977"
      ruc := "2360006800001"
      provinciaMEF := 8
      cantonMEF := 808
      provinciaINEC := 23
      cantonINEC := 2302
    }
    let gadSantoDomingo : RegistroTerritorialDPA := {
      entidadIdMEF := "122-794-0"
      ruc := "1760004060001"
      provinciaMEF := 23
      cantonMEF := 2301
      provinciaINEC := 23
      cantonINEC := 2301
    }
    let v1 : IntervaloBitemporal := { validezDesde := 20100101, validezHasta := some 20201231, conocidoDesde := 20261215, fuenteConocimiento := "MEF" }
    let v2 : IntervaloBitemporal := { validezDesde := 20210101, validezHasta := none, conocidoDesde := 20261215, fuenteConocimiento := "MEF" }
    dpaConsistenteMEFvsINEC gadSantoDomingo = true ∧
    dpaConsistenteMEFvsINEC gadLaConcordia = false ∧
    rucCoincideConProvinciaMEF parroquiaLaVillegas = false ∧
    validezSolapada v1 v2 = false := by
  decide +kernel

end LeyesEc.Estado.GrafoEstatal
