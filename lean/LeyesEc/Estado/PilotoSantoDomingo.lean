import LeyesEc.Estado.GrafoEstatal

/-!
# LeyesEc.Estado.PilotoSantoDomingo — Piloto Vertical Completo de Santo Domingo (Provincia 23)

Formalización verificable del ecosistema institucional real de la Provincia `23`
(Santo Domingo de los Tsáchilas: cantones `2301` Santo Domingo y `2302` La Concordia),
alineado con `datos/estado/piloto_santo_domingo.json` (`52` entidades activas en el
territorio: 1 GAD Provincial, 8 GADs Municipales y adscritas, 11 GADs Parroquiales +
CONAGOPARE, 8 Empresas Públicas de GAD y 24 desconcentraciones nacionales/IES/IESS).

Verificaciones reproducibles en los **3 dominios operativos obligatorios**:
1. **Uso y gestión del suelo** (CRE Art. 264 nums. 1–2, COOTAD Art. 55 lits. a–b, LOOTUGS).
2. **Vialidad** (red vial estatal MIT/ex-MTOP vs. vialidad provincial rural GAD Provincial +
   EP Santo Domingo Construye vs. vialidad urbana GAD Municipal + EP-CONST).
3. **Servicios públicos** (agua potable/saneamiento EPMAPA-SD y tránsito/transporte EPMT-SD,
   con reserva indelegable de potestad normativa/tarifaria al Concejo Municipal).
-/

namespace LeyesEc.Estado.PilotoSantoDomingo

open LeyesEc.Jerarquia
open LeyesEc.Instituciones
open LeyesEc.Estado.GrafoEstatal

/-- Actores institucionales tipados del piloto vertical Santo Domingo de los Tsáchilas (DPA 23). -/
inductive ActorSantoDomingo where
  | gadProvincialSD
  | gadMunicipalSD
  | gadMunicipalLaConcordia
  | gadParroquialRuralSD
  | epEpmapaSD
  | epEpmtSD
  | epConstSD
  | epSantoDomingoConstruye
  | epRegistroPropiedadSD
  | epRastroSD
  | epTropicoHumedo
  | epEpsilaco
  | mitExMtopDistrital23
  | maateDistrital23
  | miduviDistrital23
  | mspDistrital23
  deriving DecidableEq, Repr, BEq

/-- Catálogo exhaustivo de los 16 actores institucionales clave modelados en el piloto. -/
def todosActoresPilotoSD : List ActorSantoDomingo := [
  .gadProvincialSD,
  .gadMunicipalSD,
  .gadMunicipalLaConcordia,
  .gadParroquialRuralSD,
  .epEpmapaSD,
  .epEpmtSD,
  .epConstSD,
  .epSantoDomingoConstruye,
  .epRegistroPropiedadSD,
  .epRastroSD,
  .epTropicoHumedo,
  .epEpsilaco,
  .mitExMtopDistrital23,
  .maateDistrital23,
  .miduviDistrital23,
  .mspDistrital23
]

/-- Tipo institucional de cada actor del piloto Santo Domingo. -/
def tipoActorSD : ActorSantoDomingo → TipoInstitucion
  | .gadProvincialSD => .gadProvincial
  | .gadMunicipalSD => .gadMunicipalCantonal
  | .gadMunicipalLaConcordia => .gadMunicipalCantonal
  | .gadParroquialRuralSD => .gadParroquialRural
  | .epEpmapaSD => .empresaPublicaGAD
  | .epEpmtSD => .empresaPublicaGAD
  | .epConstSD => .empresaPublicaGAD
  | .epSantoDomingoConstruye => .empresaPublicaGAD
  | .epRegistroPropiedadSD => .empresaPublicaGAD
  | .epRastroSD => .empresaPublicaGAD
  | .epTropicoHumedo => .empresaPublicaGAD
  | .epEpsilaco => .empresaPublicaGAD
  | .mitExMtopDistrital23 => .ministerioRector
  | .maateDistrital23 => .ministerioRector
  | .miduviDistrital23 => .ministerioRector
  | .mspDistrital23 => .ministerioRector

/-- Intervalo bitemporal vigente del corte piloto Santo Domingo (`2026-08-31` / `2026-12-15`). -/
def vigenciaPilotoSD : IntervaloBitemporal := {
  validezDesde := 20260831
  validezHasta := none
  conocidoDesde := 20261215
  conocidoHasta := none
  fuenteConocimiento := "MEF eSIGEF 2026-08-31 + INEC DPA 2026"
}

/-- Grafo bitemporal de las 7 relaciones en el territorio de Santo Domingo de los Tsáchilas. -/
def aristasPilotoSantoDomingo : List AristaEstatalNormada := [
  -- 1. Adscripción (desconcentraciones nacionales -> ministerios rectores)
  { origen := "mit-distrital-23d01", destino := "ministerio-transporte-obras-publicas",
    relacion := .adscripcion, fuenteNormativa := "COA Art. 45 / Estatuto MIT", vigencia := vigenciaPilotoSD },
  { origen := "maate-distrital-23", destino := "ministerio-ambiente-agua",
    relacion := .adscripcion, fuenteNormativa := "COA Art. 45 / Estatuto MAATE", vigencia := vigenciaPilotoSD },
  { origen := "miduvi-distrital-23", destino := "ministerio-desarrollo-urbano-vivienda",
    relacion := .adscripcion, fuenteNormativa := "COA Art. 45 / Estatuto MIDUVI", vigencia := vigenciaPilotoSD },
  { origen := "msp-distrital-23d01", destino := "ministerio-salud-publica",
    relacion := .adscripcion, fuenteNormativa := "COA Art. 45 / Estatuto MSP", vigencia := vigenciaPilotoSD },
  -- 2. Competencia (rectoría sectorial sin subordinación orgánica sobre GADs)
  { origen := "ministerio-ambiente-agua", destino := "gad-provincial-santo-domingo-tsachilas",
    relacion := .competencia, fuenteNormativa := "CRE Art. 263 num. 4 / CODA Art. 26", vigencia := vigenciaPilotoSD },
  { origen := "ministerio-transporte-obras-publicas", destino := "gad-municipal-santo-domingo",
    relacion := .competencia, fuenteNormativa := "CRE Art. 261 num. 10 / LOTTTSV", vigencia := vigenciaPilotoSD },
  -- 3. Delegación (creación y encargo operativo de Empresas Públicas GAD bajo LOEP)
  { origen := "gad-municipal-santo-domingo", destino := "ep-emapa-sd",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 264 num. 4 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-santo-domingo", destino := "ep-epmt-sd",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 264 num. 6 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-santo-domingo", destino := "ep-const-sd",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 264 num. 3 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-santo-domingo", destino := "ep-registro-propiedad-sd",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 265 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "ep-sd-construye",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 263 num. 2 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-la-concordia", destino := "ep-epsilaco",
    relacion := .delegacion, fuenteNormativa := "CRE Art. 264 / LOEP Art. 5", vigencia := vigenciaPilotoSD },
  -- 4. Control (Contraloría General del Estado sobre GADs y Empresas Públicas locales)
  { origen := "cge", destino := "gad-municipal-santo-domingo",
    relacion := .control, fuenteNormativa := "CRE Art. 211 / LOCGE Art. 31", vigencia := vigenciaPilotoSD },
  { origen := "cge", destino := "gad-provincial-santo-domingo-tsachilas",
    relacion := .control, fuenteNormativa := "CRE Art. 211 / LOCGE Art. 31", vigencia := vigenciaPilotoSD },
  { origen := "cge", destino := "ep-const-sd",
    relacion := .control, fuenteNormativa := "CRE Art. 211 / LOEP Art. 47", vigencia := vigenciaPilotoSD },
  -- 5. Coordinación (horizontal entre niveles autónomos, Art. 226 y Art. 238 CRE)
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "gad-municipal-santo-domingo",
    relacion := .coordinacion, fuenteNormativa := "CRE Art. 226 / COOTAD Art. 3 lit. c", vigencia := vigenciaPilotoSD },
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "gad-parroquial-alluriquin",
    relacion := .coordinacion, fuenteNormativa := "CRE Art. 267 num. 3 / COOTAD Art. 65", vigencia := vigenciaPilotoSD },
  -- 6. Jurisdicción (articulación territorial DPA 230151 -> 2301 -> 23)
  { origen := "gad-parroquial-alluriquin", destino := "gad-municipal-santo-domingo",
    relacion := .jurisdiccion, fuenteNormativa := "INEC DPA 230151 -> 2301", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-santo-domingo", destino := "gad-provincial-santo-domingo-tsachilas",
    relacion := .jurisdiccion, fuenteNormativa := "INEC DPA 2301 -> 23", vigencia := vigenciaPilotoSD },
  { origen := "gad-municipal-la-concordia", destino := "gad-provincial-santo-domingo-tsachilas",
    relacion := .jurisdiccion, fuenteNormativa := "Ley Reformatoria 2013 / INEC DPA 2302 -> 23", vigencia := vigenciaPilotoSD },
  -- 7. Sucesión (transferencia histórica de jurisdicción de La Concordia Esmeraldas 08 -> SDT 23)
  { origen := "jurisdiccion-historica-esmeraldas-la-concordia", destino := "gad-provincial-santo-domingo-tsachilas",
    relacion := .sucesion, fuenteNormativa := "Ley Reformatoria de 2013 (R.O. S. 20, 21-06-2013)", vigencia := vigenciaPilotoSD }
]

/-- Verifica que el grafo piloto de Santo Domingo contiene activamente las 7 relaciones estatales. -/
def pilotoSDTieneLas7Relaciones (fv fc : Nat) : Bool :=
  todosLosTiposRelacionEstatal.all fun t =>
    aristasPilotoSantoDomingo.any fun e => e.relacion == t && aristaActivaNormadaEn e fv fc

-- ============================================================================
-- Dominio Operativo 1: Uso y Gestión del Suelo (CRE Art. 264 nums. 1–2 / LOOTUGS)
-- ============================================================================

/-- Cantón dentro de la Provincia 23 (Santo Domingo de los Tsáchilas). -/
inductive CantonProv23 where
  | santoDomingo2301
  | laConcordia2302
  deriving DecidableEq, Repr, BEq

/-- Determina si un actor es constitucionalmente competente para expedir regulación o
    habilitación de uso y gestión del suelo en un cantón de la Provincia 23. -/
def competenteUsoSueloSD (actor : ActorSantoDomingo) (canton : CantonProv23) : Bool :=
  match actor, canton with
  | .gadMunicipalSD, .santoDomingo2301 => true
  | .gadMunicipalLaConcordia, .laConcordia2302 => true
  | _, _ => false

-- ============================================================================
-- Dominio Operativo 2: Vialidad (Estatal vs. Provincial Rural vs. Urbana)
-- ============================================================================

/-- Clasificación constitucional de vía en Santo Domingo de los Tsáchilas. -/
inductive TipoViaSD where
  | redVialEstatal          -- E20 Alóag-Santo Domingo, E25, E38 (Art. 261 num. 10 CRE)
  | vialidadProvincialRural  -- Vías rurales interparroquiales sin incluir zonas urbanas (Art. 263 num. 2 CRE)
  | vialidadUrbanaCantonal   -- Calles y avenidas urbanas del cantón Santo Domingo (Art. 264 num. 3 CRE)
  deriving DecidableEq, Repr, BEq

/-- Titular constitucional exclusivo por tipo de vía en Santo Domingo. -/
def titularExclusivoVialidadSD : TipoViaSD → ActorSantoDomingo
  | .redVialEstatal => .mitExMtopDistrital23
  | .vialidadProvincialRural => .gadProvincialSD
  | .vialidadUrbanaCantonal => .gadMunicipalSD

/-- Ejecutor operativo (titular o Empresa Pública delegada mediante ordenanza LOEP). -/
def ejecutorOperativoVialidadValido (actor : ActorSantoDomingo) (via : TipoViaSD) : Bool :=
  match via, actor with
  | .redVialEstatal, .mitExMtopDistrital23 => true
  | .vialidadProvincialRural, .gadProvincialSD => true
  | .vialidadProvincialRural, .epSantoDomingoConstruye => true
  | .vialidadUrbanaCantonal, .gadMunicipalSD => true
  | .vialidadUrbanaCantonal, .epConstSD => true
  | _, _ => false

-- ============================================================================
-- Dominio Operativo 3: Servicios Públicos (Agua Potable y Tránsito/Transporte)
-- ============================================================================

/-- Servicio público cantonal delegado a Empresas Públicas municipales en Santo Domingo. -/
inductive ServicioPublicoSD where
  | aguaPotableYSaneamiento
  | transitoTransporteYTerminales
  deriving DecidableEq, Repr, BEq

/-- Tipo de acto sobre un servicio público cantonal: prestación operativa vs. acto normativo/tarifario. -/
inductive ActoServicioPublico where
  | prestacionOperativa
  | creacionTasaOOrdenanza
  | creacionImpuesto
  deriving DecidableEq, Repr, BEq

/-- Regla formal CRE Art. 264 + Art. 301 + LOEP:
    - La prestación operativa puede ser ejecutada por el GAD Municipal o por su EP especializada
      (`EPMAPA-SD` para agua/saneamiento, `EPMT-SD` para tránsito/transporte).
    - La creación de tasas/ordenanzas corresponde exclusivamente al Concejo Municipal (nunca a la EP).
    - La creación de impuestos está reservada a ley nacional (Art. 301 CRE; ni GAD ni EP). -/
def actoServicioPublicoValidoSD (actor : ActorSantoDomingo) (srv : ServicioPublicoSD)
    (acto : ActoServicioPublico) : Bool :=
  match acto with
  | .creacionImpuesto => false
  | .creacionTasaOOrdenanza => actor == .gadMunicipalSD
  | .prestacionOperativa =>
    match srv, actor with
    | .aguaPotableYSaneamiento, .gadMunicipalSD => true
    | .aguaPotableYSaneamiento, .epEpmapaSD => true
    | .transitoTransporteYTerminales, .gadMunicipalSD => true
    | .transitoTransporteYTerminales, .epEpmtSD => true
    | _, _ => false

-- ============================================================================
-- Teoremas verificados del Piloto Vertical Santo Domingo (kernel Lean 4.36.0)
-- ============================================================================

theorem piloto_sd_contiene_7_relaciones_bitemporales_activas :
    pilotoSDTieneLas7Relaciones 20261215 20261215 = true ∧
    aristasPilotoSantoDomingo.length = 21 := by
  decide +kernel

theorem piloto_sd_dominio1_uso_suelo_exclusivo_municipal :
    competenteUsoSueloSD .gadMunicipalSD .santoDomingo2301 = true ∧
    competenteUsoSueloSD .gadMunicipalLaConcordia .laConcordia2302 = true ∧
    competenteUsoSueloSD .gadMunicipalSD .laConcordia2302 = false ∧
    competenteUsoSueloSD .gadProvincialSD .santoDomingo2301 = false ∧
    competenteUsoSueloSD .miduviDistrital23 .santoDomingo2301 = false ∧
    competenteUsoSueloSD .epConstSD .santoDomingo2301 = false := by
  decide +kernel

theorem piloto_sd_dominio2_vialidad_particion_disjunta_y_exhaustiva :
    titularExclusivoVialidadSD .redVialEstatal = .mitExMtopDistrital23 ∧
    titularExclusivoVialidadSD .vialidadProvincialRural = .gadProvincialSD ∧
    titularExclusivoVialidadSD .vialidadUrbanaCantonal = .gadMunicipalSD ∧
    ejecutorOperativoVialidadValido .epSantoDomingoConstruye .vialidadProvincialRural = true ∧
    ejecutorOperativoVialidadValido .epSantoDomingoConstruye .vialidadUrbanaCantonal = false ∧
    ejecutorOperativoVialidadValido .epConstSD .vialidadUrbanaCantonal = true ∧
    ejecutorOperativoVialidadValido .epConstSD .redVialEstatal = false ∧
    ejecutorOperativoVialidadValido .gadMunicipalSD .redVialEstatal = false := by
  decide +kernel

theorem piloto_sd_dominio3_servicios_publicos_y_limites_ep :
    actoServicioPublicoValidoSD .epEpmapaSD .aguaPotableYSaneamiento .prestacionOperativa = true ∧
    actoServicioPublicoValidoSD .epEpmapaSD .transitoTransporteYTerminales .prestacionOperativa = false ∧
    actoServicioPublicoValidoSD .epEpmtSD .transitoTransporteYTerminales .prestacionOperativa = true ∧
    actoServicioPublicoValidoSD .epEpmapaSD .aguaPotableYSaneamiento .creacionTasaOOrdenanza = false ∧
    actoServicioPublicoValidoSD .epEpmtSD .transitoTransporteYTerminales .creacionTasaOOrdenanza = false ∧
    actoServicioPublicoValidoSD .gadMunicipalSD .aguaPotableYSaneamiento .creacionTasaOOrdenanza = true ∧
    (∀ a s, actoServicioPublicoValidoSD a s .creacionImpuesto = false) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro a s
  rfl

theorem piloto_sd_eps_son_8_y_sin_potestad_legislativa :
    let eps := todosActoresPilotoSD.filter (fun a => tipoActorSD a == .empresaPublicaGAD)
    eps.length = 8 ∧
    peldanosEmitibles .empresaPublicaGAD = [.acuerdoResolucion, .actoDecisionPoderPublico] := by
  decide +kernel

end LeyesEc.Estado.PilotoSantoDomingo
