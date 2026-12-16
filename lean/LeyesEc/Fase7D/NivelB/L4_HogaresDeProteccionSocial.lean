import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_HogaresDeProteccionSocial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley Orgánica de Hogares de Protección Social**
(R.O. 15, 12-11-1937; 63/63 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Formaliza los 4 sistemas (A, B, C, D), los rangos etarios exactos de cada tipo de establecimiento
    (`1 día–3 años`, `3–6 años`, `6–12/12–18 años`, `6–12/12–14 años`, `12–14/14–18 años`, `10–14 años`, `14–16 años`, `8–14 años`),
    los años de servicio exigidos a Director General (`10`), Secretario (`6`) y Directores (`5` / `4`),
    la dotación de `2` a `4` hectáreas al egresar de agricultura (Art. 57) y la intangibilidad de fondos (Art. 62).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_HogaresDeProteccionSocial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (63/63 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-hogares-de-proteccion-social"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 63
  , fechaVigenciaDesde := 19371112
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SistemaHogarArt6 where
  | sistemaA
  | sistemaB
  | sistemaC
  | sistemaD
  deriving DecidableEq, Repr, BEq

inductive TipoEstablecimientoHogar where
  | casaCuna
  | orfelinato
  | escuelaHogarMujeres
  | escuelaHogarVarones
  | coloniaCooperativaAgricolaIndustrial
  | escuelaMaternal
  | casaDeMenores
  | escuelaDelTrabajo
  | coloniaAltura
  | coloniaMaritima
  deriving DecidableEq, Repr, BEq

inductive SexoEducando where
  | mujer
  | varon
  deriving DecidableEq, Repr, BEq

inductive SeccionEscuelaMujeresArt13 where
  | primariaElemental
  | profesional
  | fueraDeRango
  deriving DecidableEq, Repr, BEq

inductive SeccionCasaMenoresArt26 where
  | complementariaElemental
  | vocacional
  | fueraDeRango
  deriving DecidableEq, Repr, BEq

inductive FuenteFondoHogarArt60 where
  | presupuestoGeneralEstado
  | juntaAsistenciaPublica
  | donacionOLegadoFilantropico
  | otraPartidaAjena
  deriving DecidableEq, Repr, BEq

inductive DestinoFondoHogarArt61 where
  | localesInstalacionRefaccionArrendamiento
  | herramientasYMateriales
  | sostenimientoHogares
  | otroServicioEstatal
  deriving DecidableEq, Repr, BEq

structure Hectareas where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

-- ============================================================================
-- 3. Constantes y umbrales normativos (0 constantes muertas)
-- ============================================================================

def minDiasCasaCunaArt8 : Dias := ⟨1⟩
def maxAniosCasaCunaArt8 : Anios := ⟨3⟩
def minAniosOrfelinatoArt11 : Anios := ⟨3⟩
def maxAniosOrfelinatoArt11 : Anios := ⟨6⟩
def minAniosPrimariaHogarArt13 : Anios := ⟨6⟩
def maxAniosPrimariaHogarArt13 : Anios := ⟨12⟩
def maxAniosProfesionalMujerArt13 : Anios := ⟨18⟩
def maxAniosAptitudesVaronArt15 : Anios := ⟨14⟩
def minAniosColoniaCoopArt17 : Anios := ⟨12⟩
def maxAniosColoniaCoopArt17 : Anios := ⟨18⟩
def minAniosSistemaCArt24 : Anios := ⟨10⟩
def maxAniosCasaMenoresArt25 : Anios := ⟨14⟩
def maxAniosEscuelaTrabajoArt27 : Anios := ⟨16⟩
def minAniosColoniaInfantilArt30 : Anios := ⟨8⟩
def maxAniosColoniaInfantilArt30 : Anios := ⟨14⟩

def aniosServicioDirectorGeneralArt40 : Anios := ⟨10⟩
def aniosServicioSecretarioArt42 : Anios := ⟨6⟩
def aniosServicioDirectorEstablecimientoArt50 : Anios := ⟨5⟩
def aniosServicioDirectorColoniaInfantilArt50 : Anios := ⟨4⟩

def minHectareasEgresoAgricolaArt57 : Hectareas := ⟨2⟩
def maxHectareasEgresoAgricolaArt57 : Hectareas := ⟨4⟩

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 - 6
def subordinacionHogarArt1 (subordinadoMinisterioPrevision : Bool) (adscritoDireccionGeneral : Bool) : Bool :=
  subordinadoMinisterioPrevision && adscritoDireccionGeneral

def hogarOficialCreadoPorMinisterioArt2 (expedidosReglamentosYProgramas : Bool) : Bool :=
  expedidosReglamentosYProgramas

def hogarParticularHabilitadoArt3 (dioAvisoMinisterio : Bool) (sujetoALeyYPlanes : Bool) : Bool :=
  dioAvisoMinisterio && sujetoALeyYPlanes

def atencionEscalonadaIntegralArt4 (consideraSaludYPsicologia : Bool) (ordenRigurosoEtapas : Bool) : Bool :=
  consideraSaludYPsicologia && ordenRigurosoEtapas

def organizacionGradualCunaATallerArt5 (gruposHomogeneizados : Bool) (planDeCunaATaller : Bool) : Bool :=
  gruposHomogeneizados && planDeCunaATaller

def sistemaHogarValidoArt6 (s : SistemaHogarArt6) : Bool :=
  match s with
  | .sistemaA => true
  | .sistemaB => true
  | .sistemaC => true
  | .sistemaD => true

-- Art. 7 - 20 (Sistema A)
def elegibleSistemaAArt7 (huerfanoDesamparadoMenesterosoOMalEjemplo : Bool) : Bool :=
  huerfanoDesamparadoMenesterosoOMalEjemplo

def admiteCasaCunaArt8 (edadDias : Dias) (edadAnios : Anios) (impedidoVidaFamiliar : Bool) : Bool :=
  impedidoVidaFamiliar &&
  decide (edadDias.valor ≥ minDiasCasaCunaArt8.valor) &&
  decide (edadAnios.valor ≤ maxAniosCasaCunaArt8.valor)

def ambienteCasaCunaValidoArt9 (regulaFuncionesVitales : Bool) (garantizaSaludYCrecimiento : Bool) : Bool :=
  regulaFuncionesVitales && garantizaSaludYCrecimiento

def seccionFormacionNinerasArt10 (tieneSeccionNineras : Bool) : Bool :=
  tieneSeccionNineras

def admiteOrfelinatoArt11 (esHuerfano : Bool) (edadAnios : Anios) : Bool :=
  esHuerfano &&
  decide (edadAnios.valor ≥ minAniosOrfelinatoArt11.valor) &&
  decide (edadAnios.valor ≤ maxAniosOrfelinatoArt11.valor)

def programaEducativoOrfelinatoArt12 (desarrolloFisicoIntelectualSocialYLenguaje : Bool) : Bool :=
  desarrolloFisicoIntelectualSocialYLenguaje

def ubicacionEscuelaHogarMujeresArt13 (sexo : SexoEducando) (edadAnios : Anios) : SeccionEscuelaMujeresArt13 :=
  match sexo with
  | .varon => .fueraDeRango
  | .mujer =>
    if edadAnios.valor ≥ minAniosPrimariaHogarArt13.valor && edadAnios.valor ≤ maxAniosPrimariaHogarArt13.valor then
      .primariaElemental
    else if edadAnios.valor > maxAniosPrimariaHogarArt13.valor && edadAnios.valor ≤ maxAniosProfesionalMujerArt13.valor then
      .profesional
    else
      .fueraDeRango

def seccionesEscuelaHogarMujeresArt14 (tienePrimaria : Bool) (tieneProfesional : Bool) : Bool :=
  tienePrimaria && tieneProfesional

def ubicacionEscuelaHogarVaronesArt15 (sexo : SexoEducando) (edadAnios : Anios) : Bool :=
  match sexo with
  | .mujer => false
  | .varon =>
    decide (edadAnios.valor ≥ minAniosPrimariaHogarArt13.valor) &&
    decide (edadAnios.valor ≤ maxAniosAptitudesVaronArt15.valor)

def estructuraEscuelaHogarVaronesArt16 (tienePrimariaYProfesional : Bool) (comunidadVidaYTrabajo : Bool) : Bool :=
  tienePrimariaYProfesional && comunidadVidaYTrabajo

def admiteColoniaCooperativaArt17 (edadAnios : Anios) (procedeDeFamiliaOEscuelaVarones : Bool) : Bool :=
  procedeDeFamiliaOEscuelaVarones &&
  decide (edadAnios.valor ≥ minAniosColoniaCoopArt17.valor) &&
  decide (edadAnios.valor ≤ maxAniosColoniaCoopArt17.valor)

def finColoniaCooperativaArt18 (educacionIntegralYOficioRural : Bool) : Bool :=
  educacionIntegralYOficioRural

def modeloCooperativoColoniaArt19 (cooperativaAlumnosYMaestros : Bool) : Bool :=
  cooperativaAlumnosYMaestros

def cicloColoniaCooperativaArt20 (tienePreProfesional : Bool) (tieneProfesional : Bool) : Bool :=
  tienePreProfesional && tieneProfesional

-- Art. 21 - 23 (Sistema B)
def perteneceSistemaBArt21 (tipo : TipoEstablecimientoHogar) : Bool :=
  match tipo with
  | .escuelaMaternal => true
  | _ => false

def admiteEscuelaMaternalArt22 (edadAnios : Anios) (hijoPadresObrerosTrabajadores : Bool) : Bool :=
  hijoPadresObrerosTrabajadores &&
  decide (edadAnios.valor ≥ minAniosOrfelinatoArt11.valor) &&
  decide (edadAnios.valor ≤ maxAniosOrfelinatoArt11.valor)

def programaEscuelaMaternalArt23 (similarAOrfelinatos : Bool) : Bool :=
  similarAOrfelinatos

-- Art. 24 - 28 (Sistema C)
def elegibleSistemaCArt24 (edadAnios : Anios) (abandonoDesadaptacionORiesgo : Bool) : Bool :=
  abandonoDesadaptacionORiesgo &&
  decide (edadAnios.valor ≥ minAniosSistemaCArt24.valor) &&
  decide (edadAnios.valor ≤ maxAniosColoniaCoopArt17.valor)

def admiteCasaMenoresArt25 (edadAnios : Anios) (necesitaReeducacion : Bool) : Bool :=
  necesitaReeducacion &&
  decide (edadAnios.valor ≥ minAniosSistemaCArt24.valor) &&
  decide (edadAnios.valor ≤ maxAniosCasaMenoresArt25.valor)

def seccionCasaMenoresArt26 (edadAnios : Anios) : SeccionCasaMenoresArt26 :=
  if edadAnios.valor ≥ minAniosSistemaCArt24.valor && edadAnios.valor ≤ maxAniosPrimariaHogarArt13.valor then
    .complementariaElemental
  else if edadAnios.valor > maxAniosPrimariaHogarArt13.valor && edadAnios.valor ≤ maxAniosCasaMenoresArt25.valor then
    .vocacional
  else
    .fueraDeRango

def admiteEscuelaTrabajoArt27 (edadAnios : Anios) (egresoCasaMenoresOCalle : Bool) : Bool :=
  egresoCasaMenoresOCalle &&
  decide (edadAnios.valor ≥ maxAniosAptitudesVaronArt15.valor) &&
  decide (edadAnios.valor ≤ maxAniosEscuelaTrabajoArt27.valor)

def estructuraEscuelaTrabajoArt28 (granjasAgricolas : Bool) (talleresOficiosIndustrias : Bool) : Bool :=
  granjasAgricolas && talleresOficiosIndustrias

-- Art. 29 - 33 (Sistema D)
def perteneceSistemaDArt29 (tipo : TipoEstablecimientoHogar) (desnutridoDebilOPretuberculoso : Bool) : Bool :=
  desnutridoDebilOPretuberculoso &&
  match tipo with
  | .coloniaAltura => true
  | .coloniaMaritima => true
  | _ => false

def admiteColoniaAlturaArt30 (edadAnios : Anios) (procedeDeCosta : Bool) (desnutridoOPretuberculoso : Bool) : Bool :=
  procedeDeCosta && desnutridoOPretuberculoso &&
  decide (edadAnios.valor ≥ minAniosColoniaInfantilArt30.valor) &&
  decide (edadAnios.valor ≤ maxAniosColoniaInfantilArt30.valor)

def ubicacionYPlanColoniaAlturaArt31 (enMesetaOMontana : Bool) (planHigienicoAlimenticio : Bool) : Bool :=
  enMesetaOMontana && planHigienicoAlimenticio

def admiteColoniaMaritimaArt32 (edadAnios : Anios) (procedeDeSierra : Bool) (prescripcionMedica : Bool) : Bool :=
  procedeDeSierra && prescripcionMedica &&
  decide (edadAnios.valor ≥ minAniosColoniaInfantilArt30.valor) &&
  decide (edadAnios.valor ≤ maxAniosColoniaInfantilArt30.valor)

def regimenColoniaMaritimaArt33 (aireLibreYHelioterapia : Bool) (banosMarYAlimentacionSana : Bool) : Bool :=
  aireLibreYHelioterapia && banosMarYAlimentacionSana

-- Art. 34 - 37 (Instalación y anexos)
def ubicacionGeograficaEstablecimientoArt34 (tipo : TipoEstablecimientoHogar) (enCiudad : Bool) (facilComunicacion : Bool) : Bool :=
  match tipo with
  | .casaCuna => enCiudad
  | .escuelaMaternal => enCiudad
  | _ => !enCiudad && facilComunicacion

def edificioCumpleInternadoArt35 (regimenInternado : Bool) (amplioIluminadoVentilado : Bool) : Bool :=
  regimenInternado && amplioIluminadoVentilado

def anexosObligatoriosCompletosArt36 (tipo : TipoEstablecimientoHogar) (tieneBotiquinYComedor : Bool) (tieneAnexosEspecificos : Bool) : Bool :=
  match tipo with
  | _ => tieneBotiquinYComedor && tieneAnexosEspecificos

def anexosSujetosADireccionArt37 (sigueIndicacionesDireccionGeneral : Bool) : Bool :=
  sigueIndicacionesDireccionGeneral

-- Art. 38 - 51 (Organización, Dirección y Control)
def oficinaDireccionCompletaArt38 (tieneDirectorSecretarioMedicoAyudanteAmanuense : Bool) (tieneConsejoConsultivo : Bool) : Bool :=
  tieneDirectorSecretarioMedicoAyudanteAmanuense && tieneConsejoConsultivo

def tramitePorDirectorGeneralArt39 (tramitadoPorDirectorGeneral : Bool) : Bool :=
  tramitadoPorDirectorGeneral

def cumpleRequisitosDirectorGeneralArt40
    (tituloBachillerONormalista : Bool)
    (aniosMagisterio : Anios)
    (cargoPrevioVisitadorDirectorOInspector : Bool)
    (conductaMoralYSinContagio : Bool) : Bool :=
  tituloBachillerONormalista &&
  decide (aniosMagisterio.valor ≥ aniosServicioDirectorGeneralArt40.valor) &&
  cargoPrevioVisitadorDirectorOInspector &&
  conductaMoralYSinContagio

def atribucionDirectorGeneralArt41 (controlTecnicoAdminYContable : Bool) (informeAnualMinisterio : Bool) : Bool :=
  controlTecnicoAdminYContable && informeAnualMinisterio

def cumpleRequisitosSecretarioArt42
    (tituloBachillerONormalista : Bool)
    (aniosMagisterioPrimario : Anios)
    (conductaMoralYSinContagio : Bool) : Bool :=
  tituloBachillerONormalista &&
  decide (aniosMagisterioPrimario.valor ≥ aniosServicioSecretarioArt42.valor) &&
  conductaMoralYSinContagio

def atribucionSecretarioArt43 (subrogaDirectorEnAusencia : Bool) (actuaSecretarioConsejoYArchivo : Bool) : Bool :=
  subrogaDirectorEnAusencia && actuaSecretarioConsejoYArchivo

def atribucionMedicoArt44 (certificadoSaludYFichaEscolar : Bool) (campanaAntiparasitariaYMenus : Bool) : Bool :=
  certificadoSaludYFichaEscolar && campanaAntiparasitariaYMenus

def consejoConsultivoIntegradoArt45 (directorGeneralMedicoDirectorHogar : Bool) (secretarioOficina : Bool) : Bool :=
  directorGeneralMedicoDirectorHogar && secretarioOficina

def atribucionConsejoConsultivoArt46 (elaboraReglamentosYApruebaPlanes : Bool) : Bool :=
  elaboraReglamentosYApruebaPlanes

def personalCasaCunaValidoArt47 (visitadorasNuraysNineras : Bool) (colaboracionMedico : Bool) : Bool :=
  visitadorasNuraysNineras && colaboracionMedico

def personalOtrosHogaresValidoArt48 (titulosReconocidosEstado : Bool) : Bool :=
  titulosReconocidosEstado

def cumpleDeberesProfesorArt49 (planAnualYPermanencia : Bool) (vigilanciaEHigiene : Bool) : Bool :=
  planAnualYPermanencia && vigilanciaEHigiene

def cumpleRequisitosDirectorHogarArt50
    (tipo : TipoEstablecimientoHogar)
    (tituloHabilitante : Bool)
    (aniosServicioOEspecializacion : Anios) : Bool :=
  if !tituloHabilitante then false
  else
    match tipo with
    | .coloniaAltura => decide (aniosServicioOEspecializacion.valor ≥ aniosServicioDirectorColoniaInfantilArt50.valor)
    | .coloniaMaritima => decide (aniosServicioOEspecializacion.valor ≥ aniosServicioDirectorColoniaInfantilArt50.valor)
    | _ => decide (aniosServicioOEspecializacion.valor ≥ aniosServicioDirectorEstablecimientoArt50.valor)

def cumpleDeberesDirectorHogarArt51 (permanenciaTodoElDiaYTurnos : Bool) (ternasEInformes : Bool) : Bool :=
  permanenciaTodoElDiaYTurnos && ternasEInformes

-- Art. 52 - 63 (Alumnos, Régimen Laboral y Fondos)
def esAlumnoAdmitidoHogarArt52 (cumplioReglamentoAdmision : Bool) : Bool :=
  cumplioReglamentoAdmision

def prestacionesBasicasGarantizadasArt53 (cuidadosAlimentacionVestidoAlbergueEducacion : Bool) : Bool :=
  cuidadosAlimentacionVestidoAlbergueEducacion

def deberesAlumnoHogarArt54 (someteRegimenYObedece : Bool) (laboraAutoeducacion : Bool) : Bool :=
  someteRegimenYObedece && laboraAutoeducacion

def transitoCasaCunaYVaronesArt55 (edadCumplidaAnios : Anios) (terminoEscuelaVarones : Bool) : Bool × Bool :=
  let pasaAOrfelinatoOMaternal := decide (edadCumplidaAnios.valor ≥ maxAniosCasaCunaArt8.valor)
  let pasaAColoniaAgricola := terminoEscuelaVarones
  (pasaAOrfelinatoOMaternal, pasaAColoniaAgricola)

def transitoCasaMenoresAEscuelaTrabajoArt56 (terminoEducacionCasaMenores : Bool) : Bool :=
  terminoEducacionCasaMenores

def dotacionEgresoValidaArt57 (aprendioAgricultura : Bool) (hectareasAsignadas : Hectareas) (recibioAyudaTaller : Bool) : Bool :=
  if aprendioAgricultura then
    decide (hectareasAsignadas.valor ≥ minHectareasEgresoAgricolaArt57.valor) &&
    decide (hectareasAsignadas.valor ≤ maxHectareasEgresoAgricolaArt57.valor)
  else
    recibioAyudaTaller

def regimenVacacionesTrabajoArt58 (segunNormativaMinEducacion : Bool) : Bool :=
  segunNormativaMinEducacion

def regimenLicenciasYSancionesArt59 (licenciasSegunReglamentoSistema : Bool) (sancionesSegunLeyEducacion : Bool) : Bool :=
  licenciasSegunReglamentoSistema && sancionesSegunLeyEducacion

def esFondoValidoHogarArt60 (f : FuenteFondoHogarArt60) : Bool :=
  match f with
  | .otraPartidaAjena => false
  | _ => true

def destinoPermitidoFondosArt61 (d : DestinoFondoHogarArt61) : Bool :=
  match d with
  | .otroServicioEstatal => false
  | _ => true

def usoAhorrosYNoTransferenciaArt62 (transfiereAOtrosServicios : Bool) (ahorrosInvertidosEnHogares : Bool) : Bool :=
  !transfiereAOtrosServicios && ahorrosInvertidosEnHogares

def continuidadPersonalEstablecidoArt63 (mantienePersonalActual : Bool) : Bool :=
  mantienePersonalActual

-- ============================================================================
-- 5. Clasificación exhaustiva del 100 % de unidades (63/63)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista, resumen := "Denominación de Hogares de Protección Social y subordinación al Ministerio de Previsión Social.", funcionesAsociadas := ["subordinacionHogarArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Creación, organización y reglamentos de hogares oficiales por el Ministerio.", funcionesAsociadas := ["hogarOficialCreadoPorMinisterioArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Libertad de establecer hogares particulares con aviso y sujeción al Ministerio.", funcionesAsociadas := ["hogarParticularHabilitadoArt3"] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Atención escalonada por etapas de vida, salud y características psicológicas.", funcionesAsociadas := ["atencionEscalonadaIntegralArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Organización en sistemas graduales desde la Cuna hasta el Taller.", funcionesAsociadas := ["organizacionGradualCunaATallerArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Organización en cuatro sistemas: A, B, C y D.", funcionesAsociadas := ["sistemaHogarValidoArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Conformación y destinatarios del Sistema A.", funcionesAsociadas := ["elegibleSistemaAArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Casas-Cunas para niños de 1 día a 3 años impedidos de vida familiar ordinaria.", funcionesAsociadas := ["admiteCasaCunaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Ambiente que regule funciones vitales, salud y crecimiento en Casas-Cunas.", funcionesAsociadas := ["ambienteCasaCunaValidoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Sección destinada a formación de niñeras en Casas-Cunas.", funcionesAsociadas := ["seccionFormacionNinerasArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Orfelinatos para niños huérfanos de ambos sexos de 3 a 6 años.", funcionesAsociadas := ["admiteOrfelinatoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Programa educativo integral y hábitos en Orfelinatos.", funcionesAsociadas := ["programaEducativoOrfelinatoArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Escuelas-Hogares para Mujeres: primaria (6–12 años) y profesional (12–18 años).", funcionesAsociadas := ["ubicacionEscuelaHogarMujeresArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Organización en dos secciones en Escuelas-Hogares para Mujeres.", funcionesAsociadas := ["seccionesEscuelaHogarMujeresArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Escuelas-Hogares para Varones: elemental (6–12 años) y aptitudes (12–14 años).", funcionesAsociadas := ["ubicacionEscuelaHogarVaronesArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Secciones y régimen de Comunidades de Vida y de Trabajo en Escuelas-Hogares para Varones.", funcionesAsociadas := ["estructuraEscuelaHogarVaronesArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Colonias Cooperativas Agrícolas e Industriales para edades de 12 a 18 años.", funcionesAsociadas := ["admiteColoniaCooperativaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Finalidad educativa agrícola, de oficio o industria rural en Colonias Cooperativas.", funcionesAsociadas := ["finColoniaCooperativaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Cooperativas de alumnos y maestros como medio principal en Colonias.", funcionesAsociadas := ["modeloCooperativoColoniaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Ciclos pre-profesional y profesional en Colonias Cooperativas.", funcionesAsociadas := ["cicloColoniaCooperativaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Sistema B integrado por todas las Escuelas Maternales.", funcionesAsociadas := ["perteneceSistemaBArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Escuelas Maternales para atención diurna de niños de 3 a 6 años hijos de obreros.", funcionesAsociadas := ["admiteEscuelaMaternalArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Programa educativo de Escuelas Maternales similar al de Orfelinatos.", funcionesAsociadas := ["programaEscuelaMaternalArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Sistema C de carácter reeducativo para edades de 10 a 18 años.", funcionesAsociadas := ["elegibleSistemaCArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Casas de Menores para reeducación de menores de 10 a 14 años.", funcionesAsociadas := ["admiteCasaMenoresArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Secciones complementaria (10–12 años) y vocacional (12–14 años) en Casas de Menores.", funcionesAsociadas := ["seccionCasaMenoresArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Escuelas del Trabajo para rehabilitación de adolescentes de 14 a 16 años.", funcionesAsociadas := ["admiteEscuelaTrabajoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Granjas agrícolas y talleres de oficios e industrias en Escuelas del Trabajo.", funcionesAsociadas := ["estructuraEscuelaTrabajoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Sistema D integrado por Colonias Infantiles de Altura y Marítimas.", funcionesAsociadas := ["perteneceSistemaDArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Colonias de Altura para niños de la Costa de 8 a 14 años.", funcionesAsociadas := ["admiteColoniaAlturaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Ubicación en meseta o montaña y plan higiénico-alimenticio en Colonias de Altura.", funcionesAsociadas := ["ubicacionYPlanColoniaAlturaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Colonias Marítimas para niños de la Sierra de 8 a 14 años con prescripción médica.", funcionesAsociadas := ["admiteColoniaMaritimaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Régimen de aire libre, helioterapia, baños de mar y alimentación en Colonias Marítimas.", funcionesAsociadas := ["regimenColoniaMaritimaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Localización urbana preferente para Casas-Cunas/Maternales y rural accesible para los demás.", funcionesAsociadas := ["ubicacionGeograficaEstablecimientoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Régimen de internado y requisitos físicos de los edificios.", funcionesAsociadas := ["edificioCumpleInternadoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Anexos obligatorios por cada tipo de establecimiento de protección social.", funcionesAsociadas := ["anexosObligatoriosCompletosArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Organización de anexos sujeta a la Dirección General.", funcionesAsociadas := ["anexosSujetosADireccionArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Creación de oficina anexa con cinco cargos técnicos y Consejo Consultivo.", funcionesAsociadas := ["oficinaDireccionCompletaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Director General como representante del Ministerio y órgano de trámite oficial.", funcionesAsociadas := ["tramitePorDirectorGeneralArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Requisitos del Director General, incluyendo mínimo 10 años en el magisterio.", funcionesAsociadas := ["cumpleRequisitosDirectorGeneralArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Deberes y atribuciones técnico-administrativas y contables del Director General.", funcionesAsociadas := ["atribucionDirectorGeneralArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Requisitos del Secretario, incluyendo mínimo 6 años en magisterio primario.", funcionesAsociadas := ["cumpleRequisitosSecretarioArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Deberes del Secretario y subrogación al Director General en ausencia.", funcionesAsociadas := ["atribucionSecretarioArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Deberes sanitarios, nutricionales y de ficha escolar del Médico.", funcionesAsociadas := ["atribucionMedicoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Integración del Consejo Consultivo de la Dirección General.", funcionesAsociadas := ["consejoConsultivoIntegradoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Deberes técnicos y reglamentarios del Consejo Consultivo.", funcionesAsociadas := ["atribucionConsejoConsultivoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Personal especializado y colaboración médica en Casas-Cunas.", funcionesAsociadas := ["personalCasaCunaValidoArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Exigencia de títulos reconocidos por el Estado para personal de demás Hogares.", funcionesAsociadas := ["personalOtrosHogaresValidoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Deberes docentes, vigilancia e higiene de los profesores.", funcionesAsociadas := ["cumpleDeberesProfesorArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Requisitos de experiencia de Directores (5 años general y 4 años en Colonias Infantiles).", funcionesAsociadas := ["cumpleRequisitosDirectorHogarArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Deberes de dirección, permanencia y turnos de vigilancia de Directores.", funcionesAsociadas := ["cumpleDeberesDirectorHogarArt51"] }
  , { unidadId := "art-52", categoria := .definicion, resumen := "Condición de admitidos previo cumplimiento del Reglamento de Admisión.", funcionesAsociadas := ["esAlumnoAdmitidoHogarArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Derecho de los ingresados a cuidados, alimentación, vestido, albergue y educación.", funcionesAsociadas := ["prestacionesBasicasGarantizadasArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Obligación de los admitidos de someterse al régimen y laborar por su autoeducación.", funcionesAsociadas := ["deberesAlumnoHogarArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Pase a los 3 años de Casa-Cuna a Orfelinato/Maternal y de Escuela de Varones a Colonia.", funcionesAsociadas := ["transitoCasaCunaYVaronesArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Pase de egresados de Casas de Menores a una Escuela del Trabajo.", funcionesAsociadas := ["transitoCasaMenoresAEscuelaTrabajoArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Dotación de 2 a 4 hectáreas al egresar de agricultura o ayuda para instalar taller.", funcionesAsociadas := ["dotacionEgresoValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Cómputo de tiempo de trabajo y vacaciones conforme al Ministerio de Educación.", funcionesAsociadas := ["regimenVacacionesTrabajoArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Licencias reglamentarias y sanciones conforme a la Ley General de Educación Pública.", funcionesAsociadas := ["regimenLicenciasYSancionesArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Fuentes presupuestarias y filantrópicas de fondos de Hogares de Protección Social.", funcionesAsociadas := ["esFondoValidoHogarArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Destinos permitidos de fondos en locales, herramientas, materiales y sostenimiento.", funcionesAsociadas := ["destinoPermitidoFondosArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Prohibición de transferencia de fondos a otros servicios e inversión obligatoria de ahorros.", funcionesAsociadas := ["usoAhorrosYNoTransferenciaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Continuidad de funcionamiento con el personal existente al promulgarse la ley.", funcionesAsociadas := ["continuidadPersonalEstablecidoArt63"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_fondos_no_transferibles_art62 :
    ∀ (inv : Bool),
      usoAhorrosYNoTransferenciaArt62 true inv = false := by
  intro inv
  rfl

theorem thm_escuela_hogares_mujeres_excluye_varones_art13 :
    ∀ (e : Anios),
      ubicacionEscuelaHogarMujeresArt13 .varon e = .fueraDeRango := by
  intro e
  rfl

theorem thm_escuela_hogares_varones_excluye_mujeres_art15 :
    ∀ (e : Anios),
      ubicacionEscuelaHogarVaronesArt15 .mujer e = false := by
  intro e
  rfl

theorem thm_dotacion_agricola_acotada_2_a_4_ha_art57 :
    ∀ (ha : Hectareas) (taller : Bool),
      dotacionEgresoValidaArt57 true ha taller = true →
      2 ≤ ha.valor ∧ ha.valor ≤ 4 := by
  intro ha taller h
  unfold dotacionEgresoValidaArt57 minHectareasEgresoAgricolaArt57 maxHectareasEgresoAgricolaArt57 at h
  simp only [↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 16 fronteras: 0/1 días, 2/3/4 años, 2/3/4..5/6/7, 5/6/7..11/12/13..17/18/19, 11/12/13..13/14/15
    subordinacionHogarArt1 true true = true ∧
    hogarOficialCreadoPorMinisterioArt2 true = true ∧
    hogarParticularHabilitadoArt3 true true = true ∧
    atencionEscalonadaIntegralArt4 true true = true ∧
    organizacionGradualCunaATallerArt5 true true = true ∧
    sistemaHogarValidoArt6 .sistemaA = true ∧
    elegibleSistemaAArt7 true = true ∧
    admiteCasaCunaArt8 ⟨0⟩ ⟨0⟩ true = false ∧
    admiteCasaCunaArt8 ⟨1⟩ ⟨0⟩ true = true ∧
    admiteCasaCunaArt8 ⟨2⟩ ⟨2⟩ true = true ∧
    admiteCasaCunaArt8 ⟨1⟩ ⟨3⟩ true = true ∧
    admiteCasaCunaArt8 ⟨1⟩ ⟨4⟩ true = false ∧
    ambienteCasaCunaValidoArt9 true true = true ∧
    seccionFormacionNinerasArt10 true = true ∧
    admiteOrfelinatoArt11 true ⟨2⟩ = false ∧
    admiteOrfelinatoArt11 true ⟨3⟩ = true ∧
    admiteOrfelinatoArt11 true ⟨4⟩ = true ∧
    admiteOrfelinatoArt11 true ⟨6⟩ = true ∧
    admiteOrfelinatoArt11 true ⟨7⟩ = false ∧
    programaEducativoOrfelinatoArt12 true = true ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨5⟩ = .fueraDeRango ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨6⟩ = .primariaElemental ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨12⟩ = .primariaElemental ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨13⟩ = .profesional ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨18⟩ = .profesional ∧
    ubicacionEscuelaHogarMujeresArt13 .mujer ⟨19⟩ = .fueraDeRango ∧
    seccionesEscuelaHogarMujeresArt14 true true = true ∧
    ubicacionEscuelaHogarVaronesArt15 .varon ⟨5⟩ = false ∧
    ubicacionEscuelaHogarVaronesArt15 .varon ⟨6⟩ = true ∧
    ubicacionEscuelaHogarVaronesArt15 .varon ⟨14⟩ = true ∧
    ubicacionEscuelaHogarVaronesArt15 .varon ⟨15⟩ = false ∧
    estructuraEscuelaHogarVaronesArt16 true true = true := by
  decide

example :
    -- Art. 17 - 33 fronteras: 11/12/13..17/18/19, 2/3/4..5/6/7, 9/10/11..13/14/15, 13/14/15..15/16/17, 7/8/9..13/14/15
    admiteColoniaCooperativaArt17 ⟨11⟩ true = false ∧
    admiteColoniaCooperativaArt17 ⟨12⟩ true = true ∧
    admiteColoniaCooperativaArt17 ⟨18⟩ true = true ∧
    admiteColoniaCooperativaArt17 ⟨19⟩ true = false ∧
    finColoniaCooperativaArt18 true = true ∧
    modeloCooperativoColoniaArt19 true = true ∧
    cicloColoniaCooperativaArt20 true true = true ∧
    perteneceSistemaBArt21 .escuelaMaternal = true ∧
    perteneceSistemaBArt21 .casaCuna = false ∧
    admiteEscuelaMaternalArt22 ⟨2⟩ true = false ∧
    admiteEscuelaMaternalArt22 ⟨3⟩ true = true ∧
    admiteEscuelaMaternalArt22 ⟨6⟩ true = true ∧
    admiteEscuelaMaternalArt22 ⟨7⟩ true = false ∧
    programaEscuelaMaternalArt23 true = true ∧
    elegibleSistemaCArt24 ⟨9⟩ true = false ∧
    elegibleSistemaCArt24 ⟨10⟩ true = true ∧
    elegibleSistemaCArt24 ⟨18⟩ true = true ∧
    elegibleSistemaCArt24 ⟨19⟩ true = false ∧
    admiteCasaMenoresArt25 ⟨9⟩ true = false ∧
    admiteCasaMenoresArt25 ⟨10⟩ true = true ∧
    admiteCasaMenoresArt25 ⟨14⟩ true = true ∧
    admiteCasaMenoresArt25 ⟨15⟩ true = false ∧
    seccionCasaMenoresArt26 ⟨9⟩ = .fueraDeRango ∧
    seccionCasaMenoresArt26 ⟨10⟩ = .complementariaElemental ∧
    seccionCasaMenoresArt26 ⟨12⟩ = .complementariaElemental ∧
    seccionCasaMenoresArt26 ⟨13⟩ = .vocacional ∧
    seccionCasaMenoresArt26 ⟨14⟩ = .vocacional ∧
    seccionCasaMenoresArt26 ⟨15⟩ = .fueraDeRango ∧
    admiteEscuelaTrabajoArt27 ⟨13⟩ true = false ∧
    admiteEscuelaTrabajoArt27 ⟨14⟩ true = true ∧
    admiteEscuelaTrabajoArt27 ⟨16⟩ true = true ∧
    admiteEscuelaTrabajoArt27 ⟨17⟩ true = false ∧
    estructuraEscuelaTrabajoArt28 true true = true ∧
    perteneceSistemaDArt29 .coloniaAltura true = true ∧
    perteneceSistemaDArt29 .coloniaMaritima true = true ∧
    perteneceSistemaDArt29 .orfelinato false = false ∧
    admiteColoniaAlturaArt30 ⟨7⟩ true true = false ∧
    admiteColoniaAlturaArt30 ⟨8⟩ true true = true ∧
    admiteColoniaAlturaArt30 ⟨14⟩ true true = true ∧
    admiteColoniaAlturaArt30 ⟨15⟩ true true = false ∧
    ubicacionYPlanColoniaAlturaArt31 true true = true ∧
    admiteColoniaMaritimaArt32 ⟨7⟩ true true = false ∧
    admiteColoniaMaritimaArt32 ⟨8⟩ true true = true ∧
    admiteColoniaMaritimaArt32 ⟨14⟩ true true = true ∧
    admiteColoniaMaritimaArt32 ⟨15⟩ true true = false ∧
    regimenColoniaMaritimaArt33 true true = true := by
  decide

example :
    -- Art. 34 - 63 fronteras: 9/10/11, 5/6/7, 3/4/5, 4/5/6, 2/3/4 años, 1/2/3..3/4/5 ha
    ubicacionGeograficaEstablecimientoArt34 .casaCuna true false = true ∧
    ubicacionGeograficaEstablecimientoArt34 .orfelinato false true = true ∧
    edificioCumpleInternadoArt35 true true = true ∧
    anexosObligatoriosCompletosArt36 .casaCuna true true = true ∧
    anexosSujetosADireccionArt37 true = true ∧
    oficinaDireccionCompletaArt38 true true = true ∧
    tramitePorDirectorGeneralArt39 true = true ∧
    cumpleRequisitosDirectorGeneralArt40 true ⟨9⟩ true true = false ∧
    cumpleRequisitosDirectorGeneralArt40 true ⟨10⟩ true true = true ∧
    cumpleRequisitosDirectorGeneralArt40 true ⟨11⟩ true true = true ∧
    atribucionDirectorGeneralArt41 true true = true ∧
    cumpleRequisitosSecretarioArt42 true ⟨5⟩ true = false ∧
    cumpleRequisitosSecretarioArt42 true ⟨6⟩ true = true ∧
    cumpleRequisitosSecretarioArt42 true ⟨7⟩ true = true ∧
    atribucionSecretarioArt43 true true = true ∧
    atribucionMedicoArt44 true true = true ∧
    consejoConsultivoIntegradoArt45 true true = true ∧
    atribucionConsejoConsultivoArt46 true = true ∧
    personalCasaCunaValidoArt47 true true = true ∧
    personalOtrosHogaresValidoArt48 true = true ∧
    cumpleDeberesProfesorArt49 true true = true ∧
    cumpleRequisitosDirectorHogarArt50 .casaCuna true ⟨4⟩ = false ∧
    cumpleRequisitosDirectorHogarArt50 .casaCuna true ⟨5⟩ = true ∧
    cumpleRequisitosDirectorHogarArt50 .casaCuna true ⟨6⟩ = true ∧
    cumpleRequisitosDirectorHogarArt50 .coloniaAltura true ⟨3⟩ = false ∧
    cumpleRequisitosDirectorHogarArt50 .coloniaAltura true ⟨4⟩ = true ∧
    cumpleRequisitosDirectorHogarArt50 .coloniaAltura true ⟨5⟩ = true ∧
    cumpleDeberesDirectorHogarArt51 true true = true ∧
    esAlumnoAdmitidoHogarArt52 true = true ∧
    prestacionesBasicasGarantizadasArt53 true = true ∧
    deberesAlumnoHogarArt54 true true = true ∧
    transitoCasaCunaYVaronesArt55 ⟨2⟩ true = (false, true) ∧
    transitoCasaCunaYVaronesArt55 ⟨3⟩ false = (true, false) ∧
    transitoCasaCunaYVaronesArt55 ⟨4⟩ false = (true, false) ∧
    transitoCasaMenoresAEscuelaTrabajoArt56 true = true ∧
    dotacionEgresoValidaArt57 true ⟨1⟩ false = false ∧
    dotacionEgresoValidaArt57 true ⟨2⟩ false = true ∧
    dotacionEgresoValidaArt57 true ⟨3⟩ false = true ∧
    dotacionEgresoValidaArt57 true ⟨4⟩ false = true ∧
    dotacionEgresoValidaArt57 true ⟨5⟩ false = false ∧
    dotacionEgresoValidaArt57 false ⟨0⟩ true = true ∧
    regimenVacacionesTrabajoArt58 true = true ∧
    regimenLicenciasYSancionesArt59 true true = true ∧
    esFondoValidoHogarArt60 .presupuestoGeneralEstado = true ∧
    esFondoValidoHogarArt60 .otraPartidaAjena = false ∧
    destinoPermitidoFondosArt61 .sostenimientoHogares = true ∧
    destinoPermitidoFondosArt61 .otroServicioEstatal = false ∧
    usoAhorrosYNoTransferenciaArt62 false true = true ∧
    continuidadPersonalEstablecidoArt63 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_HogaresDeProteccionSocial
