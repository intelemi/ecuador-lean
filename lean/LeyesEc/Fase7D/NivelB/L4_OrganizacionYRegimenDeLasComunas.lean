import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_OrganizacionYRegimenDeLasComunas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Organización y Régimen de las Comunas**
(Codificación R.O. 315, 16-04-2004; 27/27 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5: mínimo de `50` habitantes habituales para constituir una comuna.
  - Art. 8: cabildo integrado por `5` miembros (presidente, vicepresidente, tesorero, síndico y secretario).
  - Art. 11 y 19: elecciones en el mes de diciembre (`mes = 12`) para período anual contado desde el `1` de enero.
  - Art. 15: sesión ordinaria del cabildo el primer domingo de cada mes con quórum mínimo de `3` miembros; sesión extraordinaria a pedido de `≥ 2` vocales o del presidente.
  - Art. 16: asamblea obligatoria a pedido de `≥ 20` habitantes.
  - Art. 17: arrendamiento de bienes comunes con voto favorable de `≥ 4` miembros y plazo `≤ 5` años; fraccionamiento de predios comunales con `≥ 2/3` de la asamblea general, prohibiéndose fraccionar páramos ni tierras destinadas a siembra de bosques.
  - Art. 22 y 24: federaciones provinciales requieren `≥ 20` comunas campesinas con mayoría en cada comuna, y estatutos discutidos y aprobados en `2` sesiones distintas.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_OrganizacionYRegimenDeLasComunas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (27/27 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-organizacion-y-regimen-de-las-comunas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 27
  , fechaVigenciaDesde := 20040416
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
  , "art-26"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CargoCabildoArt8 where
  | presidente
  | vicepresidente
  | tesorero
  | sindico
  | secretario
  deriving DecidableEq, Repr, BEq

inductive TipoBienComunalArt17 where
  | predioComunalOrdinario
  | paramo
  | tierraSiembraBosques
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt14SolvenciaMoral : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado := "Reconocidas honradez y solvencia moral para integrar el cabildo"
  , motivoAbstencion :=
      "La calificación de honradez y solvencia moral corresponde a la apreciación discrecional fundada de la comunidad y del Ministro de Agricultura y Ganadería."
  , autoridadInterprete := "Asamblea comunal y Ministro de Agricultura y Ganadería"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3, 4
def adoptaNombreComunaArt1 (esParroquia : Bool) : Bool :=
  !esParroquia

def jurisdiccionParroquialArt2 (enCircunscripcionParroquia : Bool) : Bool :=
  enCircunscripcionParroquia

def adquierePersoneriaComunalArt3 (seAtieneALaLey : Bool) : Bool :=
  seAtieneALaLey

def dependenciaAdministrativaMAGArt4 (supervisadoPorMAG : Bool) : Bool :=
  supervisadoPorMAG

-- Art. 5, 6, 7
def minimoHabitantesComunaArt5 : Nat := 50

def puedeConstituirComunaArt5 (habitantesHabituales : Nat) : Bool :=
  decide (habitantesHabituales ≥ minimoHabitantesComunaArt5)

def habilitadoBienesColectivosArt6 (esHabitanteComuna : Bool) : Bool :=
  esHabitanteComuna

def patrimonioComunUsoReglamentadoArt7 (reglamentoAdecuado : Bool) : Bool :=
  reglamentoAdecuado

-- Art. 8, 9, 10
def numeroMiembrosCabildoArt8 : Nat := 5

def cabildoIntegradoCompletamenteArt8 (miembrosActivos : Nat) (cargo : CargoCabildoArt8) : Bool :=
  match cargo with
  | .presidente | .vicepresidente | .tesorero | .sindico | .secretario =>
      decide (miembrosActivos == numeroMiembrosCabildoArt8)

def registroHabitantesValidoArt9 (firmadoPresidente firmadoSecretario : Bool) : Bool :=
  firmadoPresidente && firmadoSecretario

def inventarioBienesRemitidoMAGArt10
    (modeloMAG autenticadoPresYSec remitidoMAG : Bool) : Bool :=
  modeloMAG && autenticadoPresYSec && remitidoMAG

-- Art. 11, 12, 13, 14
def mesEleccionCabildoArt11 : Nat := 12

def eleccionCabildoOportunaArt11 (mesConvocatoria : Nat) (constaEnRegistro : Bool) : Bool :=
  decide (mesConvocatoria == mesEleccionCabildoArt11) && constaEnRegistro

def votoValidoEleccionCabildoArt12 (esMayorDeEdad presideTenientePolitico : Bool) : Bool :=
  esMayorDeEdad && presideTenientePolitico

def procedeReemplazoCabildoArt13
    (mayoriaDeclarante acefaliaODisensiones : Bool) : Bool :=
  mayoriaDeclarante || acefaliaODisensiones

def esElegibleMiembroCabildoArt14 (reconocidaHonradezSolvencia : Bool) : Bool :=
  reconocidaHonradezSolvencia

-- Art. 15, 16
def quorumMinimoCabildoArt15 : Nat := 3
def minimoVocalesPedidoSesionArt15 : Nat := 2

def sesionOrdinariaValidaArt15 (esPrimerDomingoDelMes : Bool) (miembrosPresentes : Nat) : Bool :=
  esPrimerDomingoDelMes && decide (miembrosPresentes ≥ quorumMinimoCabildoArt15)

def sesionExtraordinariaConvocableArt15
    (porPresidente : Bool) (vocalesSolicitantes : Nat) : Bool :=
  porPresidente || decide (vocalesSolicitantes ≥ minimoVocalesPedidoSesionArt15)

def minimoHabitantesPeticionAsambleaArt16 : Nat := 20

def cabildoDebeRecibirAsambleaArt16 (habitantesSolicitantes : Nat) : Bool :=
  decide (habitantesSolicitantes ≥ minimoHabitantesPeticionAsambleaArt16)

-- Art. 17
def votosArrendamientoCabildoArt17 : Nat := 4
def plazoMaximoArrendamientoAniosArt17 : Anios := ⟨5⟩

def arrendamientoValidoArt17
    (votosAFavor : Nat) (escrituraPublica : Bool) (plazo : Anios) : Bool :=
  decide (votosAFavor ≥ votosArrendamientoCabildoArt17) &&
  escrituraPublica &&
  decide (plazo.valor ≤ plazoMaximoArrendamientoAniosArt17.valor)

def fraccionamientoPredioPermitidoArt17
    (tipo : TipoBienComunalArt17) (votosAFavor totalAsamblea : Nat) : Bool :=
  match tipo with
  | .paramo => false
  | .tierraSiembraBosques => false
  | .predioComunalOrdinario =>
      totalAsamblea > 0 && decide (votosAFavor * 3 ≥ totalAsamblea * 2)

-- Art. 18, 19, 20, 21
def apoyoFinancieroMAGArt18 (paraBienesColectivos : Bool) : Bool :=
  paraBienesColectivos

def mesPosesionCabildoArt19 : Nat := 1
def diaPosesionCabildoArt19 : Nat := 1

def informePosesionAnualOportunoArt19 (mes dia : Nat) (informaGestiones : Bool) : Bool :=
  decide (mes == mesPosesionCabildoArt19 && dia == diaPosesionCabildoArt19) && informaGestiones

def cargoCabildoSinRemuneracionArt20 (remunerado : Bool) : Bool :=
  !remunerado

def escrituraBienesColectivosValidaArt21 (cumplioArt17 : Bool) : Bool :=
  cumplioArt17

-- Art. 22, 23, 24, 25, 26, DFU
def minimoComunasFederacionArt22 : Nat := 20

def puedeFormarFederacionProvincialArt22
    (numComunasCampesinas : Nat) (todasAprobadasPorMayoria : Bool) : Bool :=
  decide (numComunasCampesinas ≥ minimoComunasFederacionArt22) && todasAprobadasPorMayoria

def actaConstitutivaFederacionValidaArt23 (designaDirectorioProvisional : Bool) : Bool :=
  designaDirectorioProvisional

def sesionesDiscusionEstatutosArt24 : Nat := 2

def estatutosFederacionValidosArt24 (sesionesAprobacion : Nat) (sometidoAEjecutivoPorMAG : Bool) : Bool :=
  decide (sesionesAprobacion ≥ sesionesDiscusionEstatutosArt24) && sometidoAEjecutivoPorMAG

def finFederacionValidoArt25 (respetaPersoneriaComunas : Bool) : Bool :=
  respetaPersoneriaComunas

def aprobacionEstatutosMAGArt26 (cumpleRequisitosLegales noContravieneLeyes : Bool) : Bool :=
  cumpleRequisitosLegales && noContravieneLeyes

def leyComunasVigenteDFU (publicadaRO : Bool) : Bool :=
  publicadaRO

-- ============================================================================
-- 5. Clasificación exhaustiva 27/27
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Denominación legal de comuna para todo centro poblado sin categoría de parroquia."
    , funcionesAsociadas := ["adoptaNombreComunaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sujeción jurisdiccional de la comuna a la parroquia urbana o rural correspondiente."
    , funcionesAsociadas := ["jurisdiccionParroquialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Adquisición de personería jurídica y garantía de derechos colectivos constitucionales."
    , funcionesAsociadas := ["adquierePersoneriaComunalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Dependencia administrativa y supervisión del Ministerio de Agricultura y Ganadería."
    , funcionesAsociadas := ["dependenciaAdministrativaMAGArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Umbral mínimo indispensable de 50 habitantes habituales para constituir una comuna."
    , funcionesAsociadas := ["puedeConstituirComunaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Facultad de poseer bienes colectivos por los habitantes de la comuna."
    , funcionesAsociadas := ["habilitadoBienesColectivosArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Patrimonio común de todos los habitantes y uso conforme a reglamentación libre."
    , funcionesAsociadas := ["patrimonioComunUsoReglamentadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Cabildo como órgano oficial integrado por 5 miembros (presidente, vicepresidente, tesorero, síndico, secretario)."
    , funcionesAsociadas := ["cabildoIntegradoCompletamenteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Libro de registro de habitantes llevado por presidente y secretario del cabildo."
    , funcionesAsociadas := ["registroHabitantesValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Libro de Inventarios de Bienes en común y remisión de copia autenticada al MAG."
    , funcionesAsociadas := ["inventarioBienesRemitidoMAGArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Elección anual del cabildo en el mes de diciembre por los habitantes registrados."
    , funcionesAsociadas := ["eleccionCabildoOportunaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Asamblea electoral presidida por Teniente Político y votación de mayores de edad."
    , funcionesAsociadas := ["votoValidoEleccionCabildoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de vacancia por mayoría del cabildo y designación ministerial por acefalía o disensiones."
    , funcionesAsociadas := ["procedeReemplazoCabildoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Representación judicial y extrajudicial por el cabildo y requisito de honradez y solvencia moral."
    , funcionesAsociadas := ["esElegibleMiembroCabildoArt14", "fronteraArt14SolvenciaMoral"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Sesión ordinaria el primer domingo de cada mes (quórum mínimo 3) y extraordinarias (pedido de presidente o ≥2 vocales)."
    , funcionesAsociadas := ["sesionOrdinariaValidaArt15", "sesionExtraordinariaConvocableArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Plebiscito abierto para asuntos mayores y recepción obligatoria de asamblea ante pedido de ≥20 habitantes."
    , funcionesAsociadas := ["cabildoDebeRecibirAsambleaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Atribuciones del cabildo: arrendamiento (≥4 votos, ≤5 años), fraccionamiento (≥2/3 asamblea) prohibido en páramos y bosques."
    , funcionesAsociadas := ["arrendamientoValidoArt17", "fraccionamientoPredioPermitidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Apoyo directo y financiamiento del MAG para bienes colectivos comunales."
    , funcionesAsociadas := ["apoyoFinancieroMAGArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Deberes del presidente del cabildo e informe en sesión solemne de posesión del 1 de enero."
    , funcionesAsociadas := ["informePosesionAnualOportunoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Funciones de los demás vocales del cabildo y carácter no remunerado de sus cargos."
    , funcionesAsociadas := ["cargoCabildoSinRemuneracionArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Nulidad absoluta de escrituras públicas sobre bienes colectivos otorgadas sin cumplir el Art. 17."
    , funcionesAsociadas := ["escrituraBienesColectivosValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Agrupación de ≥20 comunas campesinas en federaciones provinciales previa mayoría en cada comuna."
    , funcionesAsociadas := ["puedeFormarFederacionProvincialArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Asamblea de representantes, acta constitutiva y directorio provisional de federación."
    , funcionesAsociadas := ["actaConstitutivaFederacionValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Aprobación de estatutos de federación en dos sesiones distintas y sometimiento al Ejecutivo vía MAG."
    , funcionesAsociadas := ["estatutosFederacionValidosArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Objeto de las federaciones con respeto a la personalidad jurídica de cada comuna."
    , funcionesAsociadas := ["finFederacionValidoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Aprobación de estatutos por el MAG verificando legalidad y órganos administrativos."
    , funcionesAsociadas := ["aprobacionEstatutosMAGArt26"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Codificación desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyComunasVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_paramos_y_bosques_infranqueables_art17 :
    ∀ (votos total : Nat),
      fraccionamientoPredioPermitidoArt17 .paramo votos total = false ∧
      fraccionamientoPredioPermitidoArt17 .tierraSiembraBosques votos total = false := by
  intro votos total
  exact ⟨rfl, rfl⟩

theorem thm_arrendamiento_sobre_5_anios_nulo_art17 :
    ∀ (votos : Nat) (esc : Bool) (p : Anios),
      p.valor > 5 →
      arrendamientoValidoArt17 votos esc p = false := by
  intro votos esc p hp
  unfold arrendamientoValidoArt17 plazoMaximoArrendamientoAniosArt17
  have h : ¬ (p.valor ≤ 5) := by omega
  simp [h]

theorem thm_quorum_inferior_3_invalido_art15 :
    ∀ (dom : Bool) (n : Nat),
      n < 3 →
      sesionOrdinariaValidaArt15 dom n = false := by
  intro dom n hn
  unfold sesionOrdinariaValidaArt15 quorumMinimoCabildoArt15
  have h : ¬ (n ≥ 3) := by omega
  simp [h]

theorem thm_menor_50_habitantes_no_constituye_art5 :
    ∀ (hab : Nat),
      hab < 50 →
      puedeConstituirComunaArt5 hab = false := by
  intro hab hh
  unfold puedeConstituirComunaArt5 minimoHabitantesComunaArt5
  have h : ¬ (hab ≥ 50) := by omega
  simp [h]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    adoptaNombreComunaArt1 false = true ∧
    jurisdiccionParroquialArt2 true = true ∧
    adquierePersoneriaComunalArt3 true = true ∧
    dependenciaAdministrativaMAGArt4 true = true ∧
    -- Art. 5 frontera: 49/50/51 habitantes
    puedeConstituirComunaArt5 49 = false ∧
    puedeConstituirComunaArt5 50 = true ∧
    puedeConstituirComunaArt5 51 = true ∧
    habilitadoBienesColectivosArt6 true = true ∧
    patrimonioComunUsoReglamentadoArt7 true = true ∧
    -- Art. 8 frontera: 4/5/6 miembros
    cabildoIntegradoCompletamenteArt8 4 .presidente = false ∧
    cabildoIntegradoCompletamenteArt8 5 .presidente = true ∧
    cabildoIntegradoCompletamenteArt8 6 .presidente = false ∧
    registroHabitantesValidoArt9 true true = true ∧
    inventarioBienesRemitidoMAGArt10 true true true = true ∧
    -- Art. 11 frontera: mes 11/12/13
    eleccionCabildoOportunaArt11 11 true = false ∧
    eleccionCabildoOportunaArt11 12 true = true ∧
    eleccionCabildoOportunaArt11 13 true = false ∧
    votoValidoEleccionCabildoArt12 true true = true ∧
    procedeReemplazoCabildoArt13 true false = true ∧
    esElegibleMiembroCabildoArt14 true = true ∧
    -- Art. 15 fronteras: quórum 2/3/4, vocales 1/2/3
    sesionOrdinariaValidaArt15 true 2 = false ∧
    sesionOrdinariaValidaArt15 true 3 = true ∧
    sesionOrdinariaValidaArt15 true 4 = true ∧
    sesionExtraordinariaConvocableArt15 false 1 = false ∧
    sesionExtraordinariaConvocableArt15 false 2 = true ∧
    sesionExtraordinariaConvocableArt15 false 3 = true ∧
    -- Art. 16 frontera: 19/20/21 habitantes
    cabildoDebeRecibirAsambleaArt16 19 = false ∧
    cabildoDebeRecibirAsambleaArt16 20 = true ∧
    cabildoDebeRecibirAsambleaArt16 21 = true ∧
    -- Art. 17 fronteras: votos arrendamiento 3/4/5, plazo 4/5/6, fraccionamiento 2/3 (3 votos -> 1/2/3)
    arrendamientoValidoArt17 3 true ⟨5⟩ = false ∧
    arrendamientoValidoArt17 4 true ⟨5⟩ = true ∧
    arrendamientoValidoArt17 5 true ⟨5⟩ = true ∧
    arrendamientoValidoArt17 4 true ⟨4⟩ = true ∧
    arrendamientoValidoArt17 4 true ⟨6⟩ = false ∧
    fraccionamientoPredioPermitidoArt17 .predioComunalOrdinario 1 3 = false ∧
    fraccionamientoPredioPermitidoArt17 .predioComunalOrdinario 2 3 = true ∧
    fraccionamientoPredioPermitidoArt17 .paramo 3 3 = false ∧
    -- Art. 18, 19 (mes 1/2, día 1/2), 20, 21
    apoyoFinancieroMAGArt18 true = true ∧
    informePosesionAnualOportunoArt19 1 1 true = true ∧
    informePosesionAnualOportunoArt19 2 1 true = false ∧
    informePosesionAnualOportunoArt19 1 2 true = false ∧
    cargoCabildoSinRemuneracionArt20 false = true ∧
    escrituraBienesColectivosValidaArt21 true = true ∧
    -- Art. 22 (19/20/21 comunas), 23, 24 (1/2/3 sesiones), 25, 26, DFU
    puedeFormarFederacionProvincialArt22 19 true = false ∧
    puedeFormarFederacionProvincialArt22 20 true = true ∧
    puedeFormarFederacionProvincialArt22 21 true = true ∧
    actaConstitutivaFederacionValidaArt23 true = true ∧
    estatutosFederacionValidosArt24 1 true = false ∧
    estatutosFederacionValidosArt24 2 true = true ∧
    estatutosFederacionValidosArt24 3 true = true ∧
    finFederacionValidoArt25 true = true ∧
    aprobacionEstatutosMAGArt26 true true = true ∧
    leyComunasVigenteDFU true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_OrganizacionYRegimenDeLasComunas
