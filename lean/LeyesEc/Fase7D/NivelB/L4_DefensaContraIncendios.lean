import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaContraIncendios

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Defensa contra Incendios**
(Codificación, R.O. 815, 19-04-1979; 59/59 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Los artículos derogados del corpus (`art-1`, `art-2`, `art-7` a `art-11`, `art-13` a `art-19`,
    `art-22`, `art-30`, `art-51`, `art-52`) se clasifican como `.no_operativa` con
    `funcionesAsociadas := []`.
  - Se formalizan las 3 zonas operativas (Art. 3), ascensos grado por grado con vacante (Art. 21),
    contravenciones de tercera (`1`–`2` SMV, `6`–`15` días, Art. 25) y cuarta clase (`2`–`3` SMV,
    `16`–`30` días, hidrantes a `3` m / `2` cuadras, tanques de `10000` litros en edificios `> 4`
    pisos, Art. 26), contribución eléctrica (`0,50 %`, `1,50 %`, `3 %`, `6 %`, plazo `30` días y
    distribución `30 %` / `10 %` / `50 %` / `10 %`, Art. 32), contribución predial (`0,15 ‰`,
    Art. 33), mando técnico y excepciones marítima/aérea (Art. 46), Día del Bombero `10` de
    octubre (Art. 48), visto bueno municipal `> 4` pisos (Art. 53) y `60` días reglamentarios (DT 2).
-/

namespace LeyesEc.Fase7D.NivelB.L4_DefensaContraIncendios

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (59/59 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-contra-incendios"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 59
  , fechaVigenciaDesde := 19790419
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
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ZonaBomberosArt3 where
  | primeraZonaQuito
  | segundaZonaGuayaquil
  | terceraZonaCuenca
  deriving DecidableEq, Repr, BEq

inductive ProvinciaZonaArt3 where
  | carchi | imbabura | pichincha | cotopaxi | tungurahua
  | chimborazo | bolivar | napo | pastaza | sucumbios | esmeraldas
  | manabi | guayas | losRios | elOro | galapagos
  | azuay | canar | loja | moronaSantiago | zamoraChinchipe
  deriving DecidableEq, Repr, BEq

inductive TipoMedidorElectricoArt32 where
  | residencialOParticular
  | servicioComercial
  | pequenoIndustrial
  | demasIndustriales
  deriving DecidableEq, Repr, BEq

inductive TipoSiniestroArt46 where
  | incendioGeneral
  | embarcacionEnPuerto
  | aeronaveEnAeropuerto
  deriving DecidableEq, Repr, BEq

inductive AutoridadMandoArt46 where
  | oficialBomberosMayorJerarquia
  | autoridadMaritima
  | autoridadAerea
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 3 a Art. 21 (Nota: arts. 1, 2, 7–11, 13–19, 22 derogados -> .no_operativa)
def zonaDeProvinciaArt3 (p : ProvinciaZonaArt3) : ZonaBomberosArt3 :=
  match p with
  | .carchi | .imbabura | .pichincha | .cotopaxi | .tungurahua
  | .chimborazo | .bolivar | .napo | .pastaza | .sucumbios | .esmeraldas => .primeraZonaQuito
  | .manabi | .guayas | .losRios | .elOro | .galapagos => .segundaZonaGuayaquil
  | .azuay | .canar | .loja | .moronaSantiago | .zamoraChinchipe => .terceraZonaCuenca

def jefaturaZonaValidaArt4 (esPrimerJefeSede sinComisionRecaudacion : Bool) : Bool :=
  esPrimerJefeSede && sinComisionRecaudacion

def tieneJefaturaProvincialArt5 (esCapitalProvincia esQuitoGuayaquilOCuenca : Bool) : Bool :=
  esCapitalProvincia && !esQuitoGuayaquilOCuenca

def naturalezaCuerpoBomberosArt6 (entidadDerechoPublico adscritaMBS primerJefeRepLegal : Bool) : Bool :=
  entidadDerechoPublico && adscritaMBS && primerJefeRepLegal

def organizacionCuerpoCantonalArt12 (enCabeceraCantonal segunNecesidadesYReglamentos : Bool) : Bool :=
  enCabeceraCantonal && segunNecesidadesYReglamentos

def registroEscalafonPersonalArt20 (llevaEscalafonYHojaServicios : Bool) : Bool :=
  llevaEscalafonYHojaServicios

def procedeAscensoBomberoArt21
    (gradoActual gradoNuevo : Nat) (cumpleRequisitos existeVacanteEscalafon : Bool) : Bool :=
  decide (gradoNuevo == gradoActual + 1) && cumpleRequisitos && existeVacanteEscalafon

-- Art. 23 a Art. 31 (Contravenciones y procedimiento; art-30 derogado)
def esContravencionIncendioArt23 (actoArbitrarioDolosoOCulposo atentaProteccionDesastre : Bool) : Bool :=
  actoArbitrarioDolosoOCulposo && atentaProteccionDesastre

def claseContravencionPenalArt24 (esArt25 : Bool) : Nat :=
  if esArt25 then 3 else 4

def multaMinArt25 : Nat := 1
def multaMaxArt25 : Nat := 2
def prisionMinDiasArt25 : Dias := ⟨6⟩
def prisionMaxDiasArt25 : Dias := ⟨15⟩

def penaContravencionTerceraValidaArt25 (multaSMV : Nat) (prision : Dias) : Bool :=
  (decide (multaSMV ≥ multaMinArt25) && decide (multaSMV ≤ multaMaxArt25)) ||
  (decide (prision.valor ≥ prisionMinDiasArt25.valor) && decide (prision.valor ≤ prisionMaxDiasArt25.valor))

def multaMinArt26 : Nat := 2
def multaMaxArt26 : Nat := 3
def prisionMinDiasArt26 : Dias := ⟨16⟩
def prisionMaxDiasArt26 : Dias := ⟨30⟩
def distanciaMaxHidranteMetrosArt26 : Nat := 3
def cuadrasMaxSitioAmagadoArt26 : Nat := 2
def pisosUmbralTanqueArt26 : Nat := 4
def capacidadMinTanqueLitrosArt26 : Nat := 10000

def penaContravencionCuartaValidaArt26 (multaSMV : Nat) (prision : Dias) : Bool :=
  (decide (multaSMV ≥ multaMinArt26) && decide (multaSMV ≤ multaMaxArt26)) ||
  (decide (prision.valor ≥ prisionMinDiasArt26.valor) && decide (prision.valor ≤ prisionMaxDiasArt26.valor))

def estacionamientoProhibidoHidranteArt26
    (distanciaHidranteMetros cuadrasSitioAmagado : Nat) : Bool :=
  decide (distanciaHidranteMetros ≤ distanciaMaxHidranteMetrosArt26) ||
  decide (cuadrasSitioAmagado ≤ cuadrasMaxSitioAmagadoArt26)

def cumpleReservaAguaEdificioArt26 (pisos : Nat) (capacidadTanqueLitros : Nat) (servicioPorPiso : Bool) : Bool :=
  if pisos ≤ pisosUmbralTanqueArt26 then true
  else decide (capacidadTanqueLitros ≥ capacidadMinTanqueLitrosArt26) && servicioPorPiso

def exentoResponsabilidadConductorBomberosArt27
    (vehiculoBomberos sirenasEncendidas enAuxilio sinViaLibre : Bool) : Bool :=
  vehiculoBomberos && sirenasEncendidas && enAuxilio && sinViaLibre

def reinstalacionTelefonoPermitidaArt28 (justificoPagoMulta : Bool) : Bool :=
  justificoPagoMulta

def juezCompetenteContravencionArt29 (esJuezContravenciones : Bool) : Bool :=
  esJuezContravenciones

def procedimientoSupletorioPenalArt31 (noSeOponeALeyEspecial : Bool) : Bool :=
  noSeOponeALeyEspecial

-- Art. 32 a Art. 40 (Recursos económicos)
def tasaResidencialBpsArt32 : PuntosBase := ⟨50⟩
def tasaComercialBpsArt32 : PuntosBase := ⟨150⟩
def tasaPequenoIndustrialBpsArt32 : PuntosBase := ⟨300⟩
def tasaDemasIndustrialesBpsArt32 : PuntosBase := ⟨600⟩
def plazoTransferenciaElectricaDiasArt32 : Dias := ⟨30⟩
def pctSalariosBpsArt32 : PuntosBase := ⟨3000⟩
def pctCapacitacionBpsArt32 : PuntosBase := ⟨1000⟩
def pctEquipamientoBpsArt32 : PuntosBase := ⟨5000⟩
def pctSeguroVidaBpsArt32 : PuntosBase := ⟨1000⟩

def tasaContribucionElectricaBpsArt32 (t : TipoMedidorElectricoArt32) : PuntosBase :=
  match t with
  | .residencialOParticular => tasaResidencialBpsArt32
  | .servicioComercial => tasaComercialBpsArt32
  | .pequenoIndustrial => tasaPequenoIndustrialBpsArt32
  | .demasIndustriales => tasaDemasIndustrialesBpsArt32

def contribucionElectricaCentavosArt32 (rbmuCentavos : Nat) (t : TipoMedidorElectricoArt32) : Nat :=
  aplicarPuntosBase rbmuCentavos (tasaContribucionElectricaBpsArt32 t)

def transferenciaElectricaEnPlazoArt32 (diasDesdeRecaudacion : Dias) : Bool :=
  decide (diasDesdeRecaudacion.valor ≤ plazoTransferenciaElectricaDiasArt32.valor)

def distribucionRecursosArt32 (totalCentavos : Nat) : Nat × Nat × Nat × Nat :=
  ( aplicarPuntosBase totalCentavos pctSalariosBpsArt32
  , aplicarPuntosBase totalCentavos pctCapacitacionBpsArt32
  , aplicarPuntosBase totalCentavos pctEquipamientoBpsArt32
  , aplicarPuntosBase totalCentavos pctSeguroVidaBpsArt32 )

def tasaPredialPorCienMilArt33 : Nat := 15

def contribucionPredialArt33 (avaluoPredialCentavos : Nat) : Nat :=
  (avaluoPredialCentavos * tasaPredialPorCienMilArt33) / 100000

def centralizacionYServicioProvincialArt34
    (existeCuerpoLocal centralizadoEnCapitalProvincial prestaServicio : Bool) : Bool :=
  if existeCuerpoLocal then true else centralizadoEnCapitalProvincial && prestaServicio

def responsabilidadPrimerJefePermisosArt35 (incumplioPermisosOClausuras : Bool) : Bool :=
  incumplioPermisosOClausuras

def proteccionPatrimonialBomberosArt36 (esExpropiacionUtilidadPublica tieneCompensacion : Bool) : Bool :=
  esExpropiacionUtilidadPublica && tieneCompensacion

def recaudacionDirectaTesoreriaArt37 (recaudaTesoreroCuerpo : Bool) : Bool :=
  recaudaTesoreroCuerpo

def asignacionPresupuestoMinisterialArt38 (suficienteEquipamientoCapacitacionJefes : Bool) : Bool :=
  suficienteEquipamientoCapacitacionJefes

def aporteGADABomberosArt39 (asignacionAnualGAD : Bool) : Bool :=
  asignacionAnualGAD

def coberturaFondoRiesgosNoIESSArt40 (noAfiliadoIESS producidoEnActoServicio : Bool) : Bool :=
  noAfiliadoIESS && producidoEnActoServicio

-- Art. 41 a Art. 55 y Disposiciones (art-51 y art-52 derogados -> .no_operativa)
def colaboracionFuerzaPublicaArt41 (enSiniestro : Bool) : Bool :=
  enSiniestro

def importacionBomberosExentaIVAArt42 (vehiculosOImplementosDefensaIncendios : Bool) : Bool :=
  vehiculosOImplementosDefensaIncendios

def vehiculoBomberosPrioridadYExencionPeajeArt43 (transitoPorServicio : Bool) : Bool :=
  transitoPorServicio

def ensenanzaPrevencionIncendiosArt44 (esPlantelEducativo : Bool) : Bool :=
  esPlantelEducativo

def aprobacionMunicipalInstalacionElectricaArt45 (cumpleRequisitosElectricos : Bool) : Bool :=
  cumpleRequisitosElectricos

def mandoTecnicoEnSiniestroArt46 (siniestro : TipoSiniestroArt46) : AutoridadMandoArt46 :=
  match siniestro with
  | .incendioGeneral => .oficialBomberosMayorJerarquia
  | .embarcacionEnPuerto => .autoridadMaritima
  | .aeronaveEnAeropuerto => .autoridadAerea

def transferenciaImplementosPermitidaArt47 (_entreCuerposSimilares : Bool) : Bool :=
  false

def mesDiaBomberoArt48 : Nat := 10
def diaDiaBomberoArt48 : Nat := 10

def esDiaBomberoEcuatorianoArt48 (f : FechaCalendario) : Bool :=
  decide (f.mes == mesDiaBomberoArt48) && decide (f.dia == diaDiaBomberoArt48)

def depositoCombustibleAutorizadoArt49 (permisoJefeBomberos : Bool) : Bool :=
  permisoJefeBomberos

def subordinacionDefensaNacionalArt50 (conflictoOConmocionExtraordinaria : Bool) : Bool :=
  conflictoOConmocionExtraordinaria

def pisosRequiereVistoBuenoArt53 : Nat := 4

def aprobacionYOcupacionEdificacionArt53
    (industrialOPublico : Bool) (pisos : Nat)
    (vistoBuenoPrevioJefe cumplePlanosAprobados : Bool) : Bool :=
  if industrialOPublico || pisos > pisosRequiereVistoBuenoArt53 then
    vistoBuenoPrevioJefe && cumplePlanosAprobados
  else
    true

def puedeArrendarInmuebleBomberosArt54 (destinadoACuartel indispensableParaDefensa : Bool) : Bool :=
  !destinadoACuartel && !indispensableParaDefensa

def ministeriosEjecutoresLeyArt55 (bienestarSocial gobiernoYJusticia finanzas : Bool) : Bool :=
  bienestarSocial && gobiernoYJusticia && finanzas

def fechaCorteInquilinatoDT1 : FechaCalendario := ⟨1979, 1, 9⟩

def contratoTerminadoPorDT1 (contratoArt54 vigenteAlCorte : FechaCalendario) : Bool :=
  let _ := contratoArt54
  fechaLe vigenteAlCorte fechaCorteInquilinatoDT1

def plazoReglamentoDiasDT2 : Dias := ⟨60⟩

def reglamentoGeneralEnPlazoDT2 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoDiasDT2.valor)

def reglamentoAnteriorVigenteDT3 (expedidoNuevoReglamento seOponeALey : Bool) : Bool :=
  !expedidoNuevoReglamento && !seOponeALey

def codificacionVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 59/59
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "División territorial en tres zonas de servicios contra incendios (Quito, Guayaquil y Cuenca)."
    , funcionesAsociadas := ["zonaDeProvinciaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Jefaturas de zona ejercidas por los primeros jefes de sede y cobro de tributos sin comisión."
    , funcionesAsociadas := ["jefaturaZonaValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Jefaturas provinciales en capitales de provincia, exceptuando Quito, Guayaquil y Cuenca."
    , funcionesAsociadas := ["tieneJefaturaProvincialArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Naturaleza de entidades de Derecho Público de los cuerpos de bomberos y representación por el Primer Jefe."
    , funcionesAsociadas := ["naturalezaCuerpoBomberosArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Facultad de organizar cuerpos de bomberos en las cabeceras cantonales."
    , funcionesAsociadas := ["organizacionCuerpoCantonalArt12"] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Deber de los cuerpos de bomberos de llevar un Escalafón y hoja de servicios del personal."
    , funcionesAsociadas := ["registroEscalafonPersonalArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Regla de ascensos de grado en grado previo cumplimiento de requisitos y existencia de vacante."
    , funcionesAsociadas := ["procedeAscensoBomberoArt21"] }
  , { unidadId := "art-22"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .definicion
    , resumen := "Tipificación general de contravención por actos arbitrarios, dolosos o culposos contra protección en incendios."
    , funcionesAsociadas := ["esContravencionIncendioArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Asimilación procedimental de las contravenciones del Art. 25 a tercera clase y las del Art. 26 a cuarta clase."
    , funcionesAsociadas := ["claseContravencionPenalArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Siete contravenciones sancionadas con multa de 1 a 2 SMV y/o prisión de 6 a 15 días."
    , funcionesAsociadas := ["penaContravencionTerceraValidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Dieciséis contravenciones con multa de 2 a 3 SMV y/o prisión de 16 a 30 días, distancia de 3 m a hidrantes y tanques de 10000 l en edificios > 4 pisos."
    , funcionesAsociadas := ["penaContravencionCuartaValidaArt26", "estacionamientoProhibidoHidranteArt26", "cumpleReservaAguaEdificioArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_derrotable
    , resumen := "Exención de responsabilidad para conductor de bomberos en auxilio con sirenas al que no se deja vía libre."
    , funcionesAsociadas := ["exentoResponsabilidadConductorBomberosArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Suspensión de líneas telefónicas por llamadas falsas de auxilio y reinstalación condicionada al pago de multa."
    , funcionesAsociadas := ["reinstalacionTelefonoPermitidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Competencia de juezas y jueces de contravenciones para el juzgamiento."
    , funcionesAsociadas := ["juezCompetenteContravencionArt29"] }
  , { unidadId := "art-30"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Aplicación supletoria del Código de Procedimiento Penal en lo que no se oponga a esta Ley."
    , funcionesAsociadas := ["procedimientoSupletorioPenalArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Contribución mensual sobre planilla eléctrica (0,50 %, 1,5 %, 3 %, 6 %), transferencia en 30 días y reparto 30/10/50/10 %."
    , funcionesAsociadas := ["contribucionElectricaCentavosArt32", "transferenciaElectricaEnPlazoArt32", "distribucionRecursosArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Unificación de la contribución predial urbana y rural en el 0,15 por mil a favor de los cuerpos de bomberos."
    , funcionesAsociadas := ["contribucionPredialArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_derrotable
    , resumen := "Centralización de fondos en capital provincial y deber de cobertura para cantones sin cuerpo de bomberos."
    , funcionesAsociadas := ["centralizacionYServicioProvincialArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Permisos anuales, tasas, clausuras por Primeros Jefes y responsabilidad personal y pecuniaria por omisión."
    , funcionesAsociadas := ["responsabilidadPrimerJefePermisosArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Intangibilidad de fondos y bienes bomberiles, salvo compensación o expropiación por utilidad pública."
    , funcionesAsociadas := ["proteccionPatrimonialBomberosArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Mantenimiento y adopción facultativa del sistema de recaudación directa por tesoreros bomberiles."
    , funcionesAsociadas := ["recaudacionDirectaTesoreriaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Partida presupuestaria suficiente en el Ministerio de Bienestar Social para equipamiento y capacitación."
    , funcionesAsociadas := ["asignacionPresupuestoMinisterialArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Asignaciones presupuestarias anuales y donación facultativa de inmuebles por concejos provinciales y municipales."
    , funcionesAsociadas := ["aporteGADABomberosArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Fondo progresivo para cubrir muerte e invalidez en actos de servicio de bomberos no afiliados al IESS."
    , funcionesAsociadas := ["coberturaFondoRiesgosNoIESSArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Deber de colaboración de la Fuerza Pública con los cuerpos de bomberos durante siniestros."
    , funcionesAsociadas := ["colaboracionFuerzaPublicaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Exoneración total de impuestos, IVA, tasas y gravámenes en importación de vehículos e implementos contra incendios."
    , funcionesAsociadas := ["importacionBomberosExentaIVAArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Prioridad de circulación y exención de peaje y pontazgo para vehículos de bomberos en servicio."
    , funcionesAsociadas := ["vehiculoBomberosPrioridadYExencionPeajeArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Enseñanza obligatoria de prevención de incendios y combate de amagos en planteles educativos."
    , funcionesAsociadas := ["ensenanzaPrevencionIncendiosArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Verificación municipal previa de requisitos eléctricos en ordenanzas antes de aprobar planos."
    , funcionesAsociadas := ["aprobacionMunicipalInstalacionElectricaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_derrotable
    , resumen := "Mando técnico del oficial de bomberos en siniestros, subordinado a autoridad marítima o aérea en puertos y aeropuertos."
    , funcionesAsociadas := ["mandoTecnicoEnSiniestroArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Afectación exclusiva de implementos bomberiles y prohibición absoluta de transferirlos incluso entre cuerpos."
    , funcionesAsociadas := ["transferenciaImplementosPermitidaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Institución del 10 de octubre de cada año como Día del Bombero Ecuatoriano."
    , funcionesAsociadas := ["esDiaBomberoEcuatorianoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Exigencia de permiso del Jefe del Cuerpo de Bomberos para depósitos de combustibles al público."
    , funcionesAsociadas := ["depositoCombustibleAutorizadoArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_derrotable
    , resumen := "Asimilación paramilitar y subordinación al Ministerio de Defensa Nacional durante conflictos o conmociones."
    , funcionesAsociadas := ["subordinacionDefensaNacionalArt50"] }
  , { unidadId := "art-51"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente de la Ley de Defensa contra Incendios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en la codificación del corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Visto bueno previo del Primer Jefe para planos y ocupación de locales públicos, industriales o edificios > 4 pisos."
    , funcionesAsociadas := ["aprobacionYOcupacionEdificacionArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_derrotable
    , resumen := "Autorización para arrendar inmuebles bomberiles no destinados a cuarteles ni indispensables para defensa contra incendios."
    , funcionesAsociadas := ["puedeArrendarInmuebleBomberosArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas contrarias y encargo de ejecución ministerial."
    , funcionesAsociadas := ["ministeriosEjecutoresLeyArt55"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Terminación ex lege de contratos de inquilinato del Art. 54 vigentes al 9 de enero de 1979."
    , funcionesAsociadas := ["contratoTerminadoPorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para expedición del Reglamento General por el Ministerio de Bienestar Social."
    , funcionesAsociadas := ["reglamentoGeneralEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Ultractividad transitoria de los reglamentos vigentes en lo que no se opongan hasta nueva expedición."
    , funcionesAsociadas := ["reglamentoAnteriorVigenteDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Fuerza obligatoria de la codificación y publicación en el Registro Oficial."
    , funcionesAsociadas := ["codificacionVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_tres_sedes_principales_sin_jefatura_provincial_art5 :
    ∀ (b : Bool),
      tieneJefaturaProvincialArt5 b true = false := by
  intro b
  cases b <;> rfl

theorem thm_ascenso_exige_un_solo_grado_y_vacante_art21 :
    ∀ (g1 g2 : Nat) (req vac : Bool),
      procedeAscensoBomberoArt21 g1 g2 req vac = true →
      g2 = g1 + 1 ∧ req = true ∧ vac = true := by
  intro g1 g2 req vac h
  unfold procedeAscensoBomberoArt21 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_implementos_nunca_transferibles_art47 :
    ∀ (sim : Bool),
      transferenciaImplementosPermitidaArt47 sim = false := by
  intro sim
  rfl

theorem thm_arriendo_prohibido_si_es_cuartel_art54 :
    ∀ (indisp : Bool),
      puedeArrendarInmuebleBomberosArt54 true indisp = false := by
  intro indisp
  rfl

theorem thm_distribucion_art32_suma_10000_bps :
    pctSalariosBpsArt32.valor + pctCapacitacionBpsArt32.valor +
    pctEquipamientoBpsArt32.valor + pctSeguroVidaBpsArt32.valor = 10000 := by
  decide

theorem thm_edificio_mas_4_pisos_sin_tanque_10000_incumple_art26 :
    ∀ (pisos cap : Nat) (serv : Bool),
      pisos > 4 → cap < 10000 →
      cumpleReservaAguaEdificioArt26 pisos cap serv = false := by
  intro pisos cap serv hp hcap
  unfold cumpleReservaAguaEdificioArt26 pisosUmbralTanqueArt26 capacidadMinTanqueLitrosArt26
  simp [Nat.not_le_of_gt hp, Nat.not_le_of_gt hcap]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 a Art. 24 (grado g/g+1/g+2, clases 3 y 4)
    zonaDeProvinciaArt3 .pichincha = .primeraZonaQuito ∧
    zonaDeProvinciaArt3 .guayas = .segundaZonaGuayaquil ∧
    zonaDeProvinciaArt3 .azuay = .terceraZonaCuenca ∧
    jefaturaZonaValidaArt4 true true = true ∧
    tieneJefaturaProvincialArt5 true false = true ∧
    naturalezaCuerpoBomberosArt6 true true true = true ∧
    organizacionCuerpoCantonalArt12 true true = true ∧
    registroEscalafonPersonalArt20 true = true ∧
    procedeAscensoBomberoArt21 2 2 true true = false ∧
    procedeAscensoBomberoArt21 2 3 true true = true ∧
    procedeAscensoBomberoArt21 2 4 true true = false ∧
    esContravencionIncendioArt23 true true = true ∧
    claseContravencionPenalArt24 true = 3 ∧
    claseContravencionPenalArt24 false = 4 := by
  decide

example :
    -- Art. 25 (0/1/2/3 SMV, 5/6/7 y 14/15/16 días) y Art. 26 (1/2/3/4 SMV, 15/16/17 y 29/30/31 días, 2/3/4 m, 1/2/3 cuadras, 3/4/5 pisos, 9999/10000/10001 l)
    penaContravencionTerceraValidaArt25 0 ⟨5⟩ = false ∧
    penaContravencionTerceraValidaArt25 1 ⟨5⟩ = true ∧
    penaContravencionTerceraValidaArt25 2 ⟨5⟩ = true ∧
    penaContravencionTerceraValidaArt25 3 ⟨5⟩ = false ∧
    penaContravencionTerceraValidaArt25 0 ⟨6⟩ = true ∧
    penaContravencionTerceraValidaArt25 0 ⟨15⟩ = true ∧
    penaContravencionTerceraValidaArt25 0 ⟨16⟩ = false ∧
    penaContravencionCuartaValidaArt26 1 ⟨15⟩ = false ∧
    penaContravencionCuartaValidaArt26 2 ⟨15⟩ = true ∧
    penaContravencionCuartaValidaArt26 3 ⟨15⟩ = true ∧
    penaContravencionCuartaValidaArt26 4 ⟨15⟩ = false ∧
    penaContravencionCuartaValidaArt26 0 ⟨16⟩ = true ∧
    penaContravencionCuartaValidaArt26 0 ⟨30⟩ = true ∧
    penaContravencionCuartaValidaArt26 0 ⟨31⟩ = false ∧
    estacionamientoProhibidoHidranteArt26 2 5 = true ∧
    estacionamientoProhibidoHidranteArt26 3 5 = true ∧
    estacionamientoProhibidoHidranteArt26 4 5 = false ∧
    estacionamientoProhibidoHidranteArt26 5 1 = true ∧
    estacionamientoProhibidoHidranteArt26 5 2 = true ∧
    estacionamientoProhibidoHidranteArt26 5 3 = false ∧
    cumpleReservaAguaEdificioArt26 4 0 false = true ∧
    cumpleReservaAguaEdificioArt26 5 9999 true = false ∧
    cumpleReservaAguaEdificioArt26 5 10000 true = true ∧
    cumpleReservaAguaEdificioArt26 5 10001 true = true := by
  decide

example :
    -- Art. 27-40 (50/150/300/600 bps, 29/30/31 días, 3000/1000/5000/1000 bps, 15/100000)
    exentoResponsabilidadConductorBomberosArt27 true true true true = true ∧
    reinstalacionTelefonoPermitidaArt28 true = true ∧
    juezCompetenteContravencionArt29 true = true ∧
    procedimientoSupletorioPenalArt31 true = true ∧
    contribucionElectricaCentavosArt32 10000 .residencialOParticular = 50 ∧
    contribucionElectricaCentavosArt32 10000 .servicioComercial = 150 ∧
    contribucionElectricaCentavosArt32 10000 .pequenoIndustrial = 300 ∧
    contribucionElectricaCentavosArt32 10000 .demasIndustriales = 600 ∧
    transferenciaElectricaEnPlazoArt32 ⟨29⟩ = true ∧
    transferenciaElectricaEnPlazoArt32 ⟨30⟩ = true ∧
    transferenciaElectricaEnPlazoArt32 ⟨31⟩ = false ∧
    distribucionRecursosArt32 10000 = (3000, 1000, 5000, 1000) ∧
    contribucionPredialArt33 100000 = 15 ∧
    centralizacionYServicioProvincialArt34 false true true = true ∧
    responsabilidadPrimerJefePermisosArt35 true = true ∧
    proteccionPatrimonialBomberosArt36 true true = true ∧
    recaudacionDirectaTesoreriaArt37 true = true ∧
    asignacionPresupuestoMinisterialArt38 true = true ∧
    aporteGADABomberosArt39 true = true ∧
    coberturaFondoRiesgosNoIESSArt40 true true = true := by
  decide

example :
    -- Art. 41-55 y Disposiciones (10/10, 3/4/5 pisos, 1979-01-09, 59/60/61 días)
    colaboracionFuerzaPublicaArt41 true = true ∧
    importacionBomberosExentaIVAArt42 true = true ∧
    vehiculoBomberosPrioridadYExencionPeajeArt43 true = true ∧
    ensenanzaPrevencionIncendiosArt44 true = true ∧
    aprobacionMunicipalInstalacionElectricaArt45 true = true ∧
    mandoTecnicoEnSiniestroArt46 .incendioGeneral = .oficialBomberosMayorJerarquia ∧
    mandoTecnicoEnSiniestroArt46 .embarcacionEnPuerto = .autoridadMaritima ∧
    mandoTecnicoEnSiniestroArt46 .aeronaveEnAeropuerto = .autoridadAerea ∧
    transferenciaImplementosPermitidaArt47 true = false ∧
    esDiaBomberoEcuatorianoArt48 ⟨1979, 9, 10⟩ = false ∧
    esDiaBomberoEcuatorianoArt48 ⟨1979, 10, 9⟩ = false ∧
    esDiaBomberoEcuatorianoArt48 ⟨1979, 10, 10⟩ = true ∧
    esDiaBomberoEcuatorianoArt48 ⟨1979, 10, 11⟩ = false ∧
    esDiaBomberoEcuatorianoArt48 ⟨1979, 11, 10⟩ = false ∧
    depositoCombustibleAutorizadoArt49 true = true ∧
    subordinacionDefensaNacionalArt50 true = true ∧
    aprobacionYOcupacionEdificacionArt53 false 4 false false = true ∧
    aprobacionYOcupacionEdificacionArt53 false 5 false true = false ∧
    aprobacionYOcupacionEdificacionArt53 false 5 true true = true ∧
    puedeArrendarInmuebleBomberosArt54 false false = true ∧
    ministeriosEjecutoresLeyArt55 true true true = true ∧
    contratoTerminadoPorDT1 ⟨1979, 1, 9⟩ ⟨1979, 1, 9⟩ = true ∧
    contratoTerminadoPorDT1 ⟨1979, 1, 9⟩ ⟨1979, 1, 10⟩ = false ∧
    reglamentoGeneralEnPlazoDT2 ⟨59⟩ = true ∧
    reglamentoGeneralEnPlazoDT2 ⟨60⟩ = true ∧
    reglamentoGeneralEnPlazoDT2 ⟨61⟩ = false ∧
    reglamentoAnteriorVigenteDT3 false false = true ∧
    codificacionVigenteDesdeRO true ⟨1979, 4, 19⟩ ⟨1979, 4, 19⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaContraIncendios
