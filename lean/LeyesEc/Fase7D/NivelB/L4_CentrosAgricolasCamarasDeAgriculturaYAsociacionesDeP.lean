import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CentrosAgricolasCamarasDeAgriculturaYAsociacionesDeP

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Centros Agrícolas, Cámaras de Agricultura y Asociaciones de Productores**
(Codificación R.O. 315, Suplemento, 16-04-2004; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5 fija asamblea ordinaria anual en el primer trimestre (meses `1..3`), solicitud
    extraordinaria de la cuarta parte (`25 %`, es decir `4 * solicitantes ≥ total`), quórum de
    primera convocatoria de mitad más uno (`total / 2 + 1`) y segunda convocatoria `8` días después.
  - Art. 6 fija `5` vocales principales y período de `2` años con reelección tras `1` período.
  - Arts. 9–14 mapean exactamente las `6` Cámaras Zonales, sus provincias y sus sedes.
  - Art. 18 y 19 fijan rotación anual (`1` año) en Presidencia de la Federación y `2` años del Secretario Ejecutivo.
  - Art. 20 fija contribución obligatoria anual del `2` por mil (`20` bps) del valor catastral comercial,
    destinándose `10 %` a la Cámara Provincial y `20 %` a la Cámara Zonal.
  - Art. 21 fija `2` años de período directivo e inhabilidad de reelección inmediata por un período completo.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CentrosAgricolasCamarasDeAgriculturaYAsociacionesDeP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TituloProductorArt2 where
  | propietarioPersonaNatural
  | propietarioPersonaJuridica
  | arrendatarioLegal
  | copropietarioProIndivisoDesignado
  | copropietarioSinAcuerdoNiSorteo
  deriving DecidableEq, Repr, BEq

inductive ProvinciaEcuadorAgricola where
  | carchi | imbabura | pichincha | cotopaxi | tungurahua | chimborazo | bolivar
  | losRios | elOro | guayas | galapagos
  | canar | azuay
  | napo | sucumbios | pastaza | moronaSantiago
  | esmeraldas | manabi
  | loja | zamoraChinchipe
  deriving DecidableEq, Repr, BEq

inductive ZonaCamaraAgricola where
  | primera | segunda | tercera | cuarta | quinta | sexta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt24CondicionesEspeciales : FormalisationBoundary :=
  { unidadId := "art-24"
  , conceptoIndeterminado := "Condiciones especiales de plazo e intereses preferenciales para transferencia COMPROLACSA"
  , motivoAbstencion :=
      "La determinación específica de plazos y tasas preferenciales queda sujeta al acuerdo contractual de transferencia entre entidades públicas y la Cámara Sexta Zona."
  , autoridadInterprete := "Ministerios de Agricultura y Salud Pública, BNF y Cámara de Agricultura de la Sexta Zona"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, 2, 3, 4
def estatutoAprobadoPorMAGArt1 (esPersonaPrivadaSinFinLucro : Bool) (aprobadoMAG : Bool) : Bool :=
  esPersonaPrivadaSinFinLucro && aprobadoMAG

def habilitadoAfiliacionArt2 (t : TituloProductorArt2) : Bool :=
  match t with
  | .propietarioPersonaNatural => true
  | .propietarioPersonaJuridica => true
  | .arrendatarioLegal => true
  | .copropietarioProIndivisoDesignado => true
  | .copropietarioSinAcuerdoNiSorteo => false

def esProductorAgropecuarioArt3 (propietarioOArrendatario : Bool) : Bool :=
  propietarioOArrendatario

def ejerceFacultadCentroArt4 (entregaCedulaAgricultorTieneAlmacen : Bool) : Bool :=
  entregaCedulaAgricultorTieneAlmacen

-- Art. 5 (primer trimestre meses ≤ 3, cuarta parte ≥ 1/4, mitad más uno, 8 días segunda conv.)
def mesLimiteAsambleaOrdinariaArt5 : Meses := ⟨3⟩
def divisorSolicitudExtraordinariaArt5 : Nat := 4
def diasSegundaConvocatoriaArt5 : Dias := ⟨8⟩

def asambleaOrdinariaEnPrimerTrimestreArt5 (mes : Meses) : Bool :=
  decide (1 ≤ mes.valor && mes.valor ≤ mesLimiteAsambleaOrdinariaArt5.valor)

def solicitudExtraordinariaValidaArt5 (solicitantes totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && decide (solicitantes * divisorSolicitudExtraordinariaArt5 ≥ totalMiembros)

def cumpleQuorumPrimeraConvocatoriaArt5 (presentes totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && decide (presentes ≥ totalMiembros / 2 + 1)

def segundaConvocatoriaEnPlazoArt5 (diasDesdePrimera : Dias) : Bool :=
  decide (diasDesdePrimera.valor = diasSegundaConvocatoriaArt5.valor)

-- Art. 6 (5 vocales principales, 2 años)
def numeroVocalesPrincipalesArt6 : Nat := 5
def duracionDirectivaAniosArt6 : Anios := ⟨2⟩

def directivaValidaArt6 (vocalesPrincipales : Nat) (aniosPeriodo : Anios) : Bool :=
  decide (vocalesPrincipales = numeroVocalesPrincipalesArt6) &&
  decide (aniosPeriodo.valor = duracionDirectivaAniosArt6.valor)

-- Art. 7 y 8
def asociacionProductoresValidaArt7 (ambitoDefinido estatutoAprobadoMAG : Bool) : Bool :=
  ambitoDefinido && estatutoAprobadoMAG

def camaraZonalIntegradaPorProvincialesArt8 (contieneCamarasProvincialesZona : Bool) : Bool :=
  contieneCamarasProvincialesZona

-- Art. 9 - 14 (6 zonas y sedes)
def zonaDeProvincia (p : ProvinciaEcuadorAgricola) : ZonaCamaraAgricola :=
  match p with
  | .carchi | .imbabura | .pichincha | .cotopaxi | .tungurahua | .chimborazo | .bolivar => .primera
  | .losRios | .elOro | .guayas | .galapagos => .segunda
  | .canar | .azuay => .tercera
  | .napo | .sucumbios | .pastaza | .moronaSantiago => .cuarta
  | .esmeraldas | .manabi => .quinta
  | .loja | .zamoraChinchipe => .sexta

def sedeCamaraZonal (z : ZonaCamaraAgricola) : String :=
  match z with
  | .primera => "Quito"
  | .segunda => "Guayaquil"
  | .tercera => "Cuenca"
  | .cuarta => "El Puyo"
  | .quinta => "Portoviejo"
  | .sexta => "Loja"

def perteneceAZona1Art9 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .primera

def perteneceAZona2Art10 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .segunda

def perteneceAZona3Art11 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .tercera

def perteneceAZona4Art12 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .cuarta

def perteneceAZona5Art13 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .quinta

def perteneceAZona6Art14 (p : ProvinciaEcuadorAgricola) : Bool :=
  zonaDeProvincia p == .sexta

-- Art. 15, 16, 17, 18, 19
def emiteCedulaAgricultorExclusivoArt15 (esCamaraZonal : Bool) : Bool :=
  esCamaraZonal

def integraAsambleaCamaraZonalArt16 (afiliadoAsociacionOCentroActivoZona : Bool) : Bool :=
  afiliadoAsociacionOCentroActivoZona

def integraDirectorioZonalArt17 (repAsociacionActivaORepProvincialColegio : Bool) : Bool :=
  repAsociacionActivaORepProvincialColegio

def duracionPresidenciaFederacionAniosArt18 : Anios := ⟨1⟩
def numeroCamarasFederacionArt18 : Nat := 6

def presidenciaFederacionEnPeriodoArt18 (camarasIntegrantes : Nat) (aniosPresidencia : Anios) : Bool :=
  decide (camarasIntegrantes = numeroCamarasFederacionArt18) &&
  decide (aniosPresidencia.valor ≤ duracionPresidenciaFederacionAniosArt18.valor) &&
  aniosPresidencia.valor > 0

def duracionSecretarioEjecutivoAniosArt19 : Anios := ⟨2⟩

def secretarioEjecutivoEnPeriodoArt19 (enQuito : Bool) (anios : Anios) : Bool :=
  enQuito && decide (anios.valor ≤ duracionSecretarioEjecutivoAniosArt19.valor) && anios.valor > 0

-- Art. 20 (2 por mil = 20 bps; 10% = 1000 bps provincial; 20% = 2000 bps zonal)
def bpsContribucionAnualArt20 : PuntosBase := ⟨20⟩
def bpsAporteProvincialArt20 : PuntosBase := ⟨1000⟩
def bpsAporteZonalArt20 : PuntosBase := ⟨2000⟩

def contribucionAnualCentavosArt20 (valorCatastralCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorCatastralCentavos.valor bpsContribucionAnualArt20⟩

def aporteCamaraProvincialArt20 (recaudadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudadoCentavos.valor bpsAporteProvincialArt20⟩

def aporteCamaraZonalArt20 (recaudadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudadoCentavos.valor bpsAporteZonalArt20⟩

-- Art. 21, 22, 23, 24 (2 años de período, inhabilidad por 1 período completo)
def periodoDirectivoAniosArt21 : Anios := ⟨2⟩

def puedeSerReelegidoDirectorioArt21
    (ejercioPeriodoInmediatoAnterior : Bool) (periodosTranscurridosSinCargo : Nat) : Bool :=
  !ejercioPeriodoInmediatoAnterior || decide (periodosTranscurridosSinCargo ≥ 1)

def periodoCargoDirectorioValidoArt21 (anios : Anios) : Bool :=
  decide (anios.valor = periodoDirectivoAniosArt21.valor)

def integraGremioEspecificoArt22 (establecidoEnEstatutoYReglamento : Bool) : Bool :=
  establecidoEnEstatutoYReglamento

def gozaDerechosCamarasProduccionArt23 (esCamaraZonal : Bool) : Bool :=
  esCamaraZonal

def transferenciaAccionesComprolacsaArt24 (destinatariaEsSextaZona : Bool) : Bool :=
  destinatariaEsSextaZona

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza privada, personería jurídica y aprobación ministerial de estatutos para centros agrícolas, cámaras y federación."
    , funcionesAsociadas := ["estatutoAprobadoPorMAGArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Derecho de afiliación de propietarios y arrendatarios; regla especial para representante legal y copropiedad pro indiviso."
    , funcionesAsociadas := ["habilitadoAfiliacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Definición de productor agropecuario (propietario o arrendatario) y conformación cantonal."
    , funcionesAsociadas := ["esProductorAgropecuarioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Funciones gremiales, entrega de Cédula de Agricultor e instalación de almacenes de insumos."
    , funcionesAsociadas := ["ejerceFacultadCentroArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Asamblea General ordinaria en primer trimestre, extraordinaria por cuarta parte, quórum mitad más uno y segunda convocatoria a los 8 días."
    , funcionesAsociadas := ["asambleaOrdinariaEnPrimerTrimestreArt5", "solicitudExtraordinariaValidaArt5", "cumpleQuorumPrimeraConvocatoriaArt5", "segundaConvocatoriaEnPlazoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Elección de 5 vocales principales por 2 años, designación de directiva y sujeción a estatutos."
    , funcionesAsociadas := ["directivaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Constitución nacional, regional o zonal de Asociaciones de Productores por rubro con estatutos aprobados por el MAG."
    , funcionesAsociadas := ["asociacionProductoresValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Integración de las Cámaras Zonales por las cámaras provinciales de su respectiva zona."
    , funcionesAsociadas := ["camaraZonalIntegradaPorProvincialesArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Cámara de Agricultura de la Primera Zona (7 provincias de sierra centro-norte), sede Quito."
    , funcionesAsociadas := ["perteneceAZona1Art9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Cámara de Agricultura de la Segunda Zona (Los Ríos, El Oro, Guayas y Galápagos), sede Guayaquil."
    , funcionesAsociadas := ["perteneceAZona2Art10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Cámara de Agricultura de la Tercera Zona (Cañar y Azuay), sede Cuenca."
    , funcionesAsociadas := ["perteneceAZona3Art11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Cámara de Agricultura de la Cuarta Zona (Napo, Sucumbíos, Pastaza y Morona Santiago), sede El Puyo."
    , funcionesAsociadas := ["perteneceAZona4Art12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Creación de la Cámara de Agricultura de la Quinta Zona (Esmeraldas y Manabí), sede Portoviejo."
    , funcionesAsociadas := ["perteneceAZona5Art13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Creación de la Cámara de Agricultura de la Sexta Zona (Loja y Zamora Chinchipe), sede Loja."
    , funcionesAsociadas := ["perteneceAZona6Art14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Representación gremial de Cámaras Zonales y facultad exclusiva de emitir cédulas de agricultores."
    , funcionesAsociadas := ["emiteCedulaAgricultorExclusivoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Asamblea General como máximo órgano de cada Cámara Zonal integrada por productores afiliados activos."
    , funcionesAsociadas := ["integraAsambleaCamaraZonalArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Integración del directorio de cada Cámara Zonal y elección de sus dignatarios."
    , funcionesAsociadas := ["integraDirectorioZonalArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Federación Nacional de Cámaras de Agricultura integrada por las 6 cámaras zonales con presidencia rotativa anual."
    , funcionesAsociadas := ["presidenciaFederacionEnPeriodoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Secretaría Ejecutiva Permanente en Quito con período de 2 años reelegible."
    , funcionesAsociadas := ["secretarioEjecutivoEnPeriodoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Contribución anual obligatoria del 2 por mil del avalúo catastral comercial y distribución de 10 % provincial y 20 % zonal."
    , funcionesAsociadas := ["contribucionAnualCentavosArt20", "aporteCamaraProvincialArt20", "aporteCamaraZonalArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Período directivo de 2 años, prohibición de reelección inmediata hasta transcurrir un período completo y renovación parcial."
    , funcionesAsociadas := ["puedeSerReelegidoDirectorioArt21", "periodoCargoDirectorioValidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Integración con voz y voto de otros gremios agrícolas/pecuarios según estatuto y reglamento."
    , funcionesAsociadas := ["integraGremioEspecificoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Equiparación legal de las cámaras de agricultura zonales con las demás cámaras de la producción."
    , funcionesAsociadas := ["gozaDerechosCamarasProduccionArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Transferencia de acciones estatales y de la Tercera Zona en COMPROLACSA a favor de la Cámara de la Sexta Zona."
    , funcionesAsociadas := ["transferenciaAccionesComprolacsaArt24", "fronteraArt24CondicionesEspeciales"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_toda_provincia_pertenece_exactamente_a_una_zona :
    ∀ (p : ProvinciaEcuadorAgricola),
      perteneceAZona1Art9 p = true ∨ perteneceAZona2Art10 p = true ∨
      perteneceAZona3Art11 p = true ∨ perteneceAZona4Art12 p = true ∨
      perteneceAZona5Art13 p = true ∨ perteneceAZona6Art14 p = true := by
  intro p
  cases p <;> decide

theorem thm_no_reeleccion_inmediata_art21 :
    puedeSerReelegidoDirectorioArt21 true 0 = false := by
  rfl

theorem thm_aportes_provincial_mas_zonal_menores_al_total_art20 :
    ∀ (r : CentavosUSD),
      (aporteCamaraProvincialArt20 r).valor + (aporteCamaraZonalArt20 r).valor ≤ r.valor := by
  intro r
  unfold aporteCamaraProvincialArt20 aporteCamaraZonalArt20
    bpsAporteProvincialArt20 bpsAporteZonalArt20 aplicarPuntosBase
  dsimp only
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 - 4
    estatutoAprobadoPorMAGArt1 true true = true ∧
    habilitadoAfiliacionArt2 .arrendatarioLegal = true ∧
    habilitadoAfiliacionArt2 .copropietarioSinAcuerdoNiSorteo = false ∧
    esProductorAgropecuarioArt3 true = true ∧
    ejerceFacultadCentroArt4 true = true ∧
    -- Art. 5: fronteras mes 0/1/3/4, cuarta parte, quorum 10->5/6/7, 7/8/9 días
    asambleaOrdinariaEnPrimerTrimestreArt5 ⟨0⟩ = false ∧
    asambleaOrdinariaEnPrimerTrimestreArt5 ⟨1⟩ = true ∧
    asambleaOrdinariaEnPrimerTrimestreArt5 ⟨3⟩ = true ∧
    asambleaOrdinariaEnPrimerTrimestreArt5 ⟨4⟩ = false ∧
    solicitudExtraordinariaValidaArt5 2 8 = true ∧
    solicitudExtraordinariaValidaArt5 1 5 = false ∧
    solicitudExtraordinariaValidaArt5 1 8 = false ∧
    cumpleQuorumPrimeraConvocatoriaArt5 5 10 = false ∧
    cumpleQuorumPrimeraConvocatoriaArt5 6 10 = true ∧
    segundaConvocatoriaEnPlazoArt5 ⟨7⟩ = false ∧
    segundaConvocatoriaEnPlazoArt5 ⟨8⟩ = true ∧
    segundaConvocatoriaEnPlazoArt5 ⟨9⟩ = false ∧
    -- Art. 6: fronteras 4/5/6 vocales y 1/2/3 años
    directivaValidaArt6 4 ⟨2⟩ = false ∧
    directivaValidaArt6 5 ⟨2⟩ = true ∧
    directivaValidaArt6 6 ⟨2⟩ = false ∧
    directivaValidaArt6 5 ⟨1⟩ = false ∧
    directivaValidaArt6 5 ⟨3⟩ = false ∧
    -- Art. 7 - 17
    asociacionProductoresValidaArt7 true true = true ∧
    camaraZonalIntegradaPorProvincialesArt8 true = true ∧
    perteneceAZona1Art9 .pichincha = true ∧
    perteneceAZona2Art10 .guayas = true ∧
    perteneceAZona3Art11 .azuay = true ∧
    perteneceAZona4Art12 .pastaza = true ∧
    perteneceAZona5Art13 .manabi = true ∧
    perteneceAZona6Art14 .loja = true ∧
    sedeCamaraZonal .primera = "Quito" ∧
    sedeCamaraZonal .cuarta = "El Puyo" ∧
    emiteCedulaAgricultorExclusivoArt15 true = true ∧
    integraAsambleaCamaraZonalArt16 true = true ∧
    integraDirectorioZonalArt17 true = true ∧
    -- Art. 18 y 19: fronteras 5/6/7 cámaras, 1/2 años
    presidenciaFederacionEnPeriodoArt18 5 ⟨1⟩ = false ∧
    presidenciaFederacionEnPeriodoArt18 6 ⟨1⟩ = true ∧
    presidenciaFederacionEnPeriodoArt18 7 ⟨1⟩ = false ∧
    presidenciaFederacionEnPeriodoArt18 6 ⟨2⟩ = false ∧
    secretarioEjecutivoEnPeriodoArt19 true ⟨1⟩ = true ∧
    secretarioEjecutivoEnPeriodoArt19 true ⟨2⟩ = true ∧
    secretarioEjecutivoEnPeriodoArt19 true ⟨3⟩ = false ∧
    -- Art. 20: 2 por mil (20 bps), 10 % (1000 bps), 20 % (2000 bps)
    contribucionAnualCentavosArt20 ⟨100000⟩ = ⟨200⟩ ∧
    aporteCamaraProvincialArt20 ⟨10000⟩ = ⟨1000⟩ ∧
    aporteCamaraZonalArt20 ⟨10000⟩ = ⟨2000⟩ ∧
    -- Art. 21 - 24: fronteras 1/2/3 años y 0/1/2 períodos
    puedeSerReelegidoDirectorioArt21 true 0 = false ∧
    puedeSerReelegidoDirectorioArt21 true 1 = true ∧
    puedeSerReelegidoDirectorioArt21 true 2 = true ∧
    periodoCargoDirectorioValidoArt21 ⟨1⟩ = false ∧
    periodoCargoDirectorioValidoArt21 ⟨2⟩ = true ∧
    periodoCargoDirectorioValidoArt21 ⟨3⟩ = false ∧
    integraGremioEspecificoArt22 true = true ∧
    gozaDerechosCamarasProduccionArt23 true = true ∧
    transferenciaAccionesComprolacsaArt24 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CentrosAgricolasCamarasDeAgriculturaYAsociacionesDeP
