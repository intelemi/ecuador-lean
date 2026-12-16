import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 de la
**Ley de Seguridad Social** (`ley-de-seguridad-social`, Arts. 1.1–102,
excluyendo el núcleo artesanal `art-1`, `art-2`, `art-11` y `art-73`):
- Transparencia en 30 días (Art. 1.1), contingencias protegidas y financiamiento (Arts. 3–10)
- Principios de materia gravada, BPA, tope del 20 % en exenciones y aporte campesino 2 %-3 % (Arts. 12–15.1)
- Autonomía del IESS, órganos de gobierno, Consejo Directivo, Dirección General/Provincial y
  Comisiones de Apelaciones y Controversias (Arts. 16–45)
- Fondos separados, presupuesto consolidado, tope 3 % gastos administrativos y gestión financiera (Arts. 49–60)
- Inversiones privativas y no privativas, créditos hipotecarios (25/15 años, 30d/3 cuotas) y
  quirografarios (36 imposiciones, 60 SBU, 5 años), recaudación, mora patronal, purga de mora,
  responsabilidad patronal y cobertura del Seguro General de Salud (Arts. 61–102).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-seguridad-social"
def codigoPadre : String := "LeySeguridadSocial"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1-1", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-10", "art-12", "art-13", "art-14", "art-15", "art-15-1", "art-16", "art-17"
  , "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25"
  , "art-26", "art-27", "art-28", "art-28-1", "art-28-2", "art-28-3", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38"
  , "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46"
  , "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62"
  , "art-62-innum-1", "art-62-innum-2", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68"
  , "art-69", "art-70", "art-71", "art-72", "art-74", "art-75", "art-76", "art-77"
  , "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85"
  , "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101"
  , "art-102"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ContingenciaSeguroUniversalArt3 where
  | enfermedad
  | maternidad
  | riesgosTrabajo
  | vejez
  | muerte
  | invalidezYDiscapacidad
  | cesantia
  | seguroDesempleo
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoSUOArt4 where
  | aportacionIndividual
  | aportacionPatronalCodigoTrabajo
  | aportacionPatronalServicioCivil
  | contribucionEstado
  | reservasSolidaridadIntergeneracional
  | cuentasAhorroIndividual
  | dividendosDeudaPublicaYPrivada
  | dividendosDeudaGobiernoNacional
  | rentasPropiedadesYAcciones
  | enajenacionActivos
  | ingresosServiciosMedicos
  | leyesEspeciales
  | herenciasLegadosDonaciones
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoSSCArt5 where
  | aporteSolidario
  | contribucionSegurosPublicosYPrivados
  | aporteDiferenciadoCampesino
  | contribucionEstadoDependientes
  | asignacionesEjecutiva
  deriving DecidableEq, Repr, BEq

inductive SujetoAseguramientoArt10 where
  | trabajadorDependiente
  | afiliadoVoluntarioSinDependencia
  | afiliadoCampesinoNoJefe
  | jefeFamiliaCampesina
  | jubilado
  | beneficiarioOrfandad
  | beneficiarioViudez
  | jefaDeHogar
  | trabajoNoRemuneradoHogar
  deriving DecidableEq, Repr, BEq

inductive PrincipioMateriaGravadaArt12 where
  | congruencia
  | hechoGenerador
  | determinacionObjetiva
  deriving DecidableEq, Repr, BEq

inductive PrincipioOrganizacionIESSArt18 where
  | autonomia
  | divisionSeguros
  | desconcentracionGeografica
  | descentralizacionOperativa
  | controlInternoDescentralizadoYJerarquico
  | rendicionCuentas
  | garantiaBuenGobierno
  deriving DecidableEq, Repr, BEq

inductive OrganoGobiernoIESSArt20 where
  | consejoDirectivo
  | direccionGeneral
  | direccionProvincial
  deriving DecidableEq, Repr, BEq

inductive OrganoGestionIESSArt21 where
  | direccionSaludIndividualYFamiliar
  | direccionSistemaPensiones
  | direccionRiesgosTrabajo
  | direccionSeguroSocialCampesino
  deriving DecidableEq, Repr, BEq

inductive OrganoReclamacionIESSArt22 where
  | comisionNacionalApelaciones
  | comisionProvincialPrestacionesControversias
  deriving DecidableEq, Repr, BEq

inductive OrganoTecnicoAuxiliarArt23 where
  | direccionActuarial
  deriving DecidableEq, Repr, BEq

inductive MisionConsejoDirectivoArt26 where
  | normativaOrganizacionYFuncionamiento
  | planeamientoEstrategicoAhorroPrevisional
  | regulacionYSupervisionDirecciones
  | fiscalizacionActosAdministracion
  deriving DecidableEq, Repr, BEq

inductive AmbitoDireccionGeneralArt31 where
  | ejecucionProgramasPrevisionales
  | administracionFondosPropiosYSeguros
  | recaudacionContribucionesEIngresos
  | gestionEjecutivaEInformacionConsejo
  deriving DecidableEq, Repr, BEq

inductive AmbitoDireccionProvincialArt35 where
  | estrategiasAseguramientoObligatorio
  | recaudacionOportunaCircunscripcion
  | calificacionDerechoPrestaciones
  | cuentasPatronalesIndividualesYCoactiva
  deriving DecidableEq, Repr, BEq

inductive EstadoApelacionArt41 where
  | resueltaEnPlazo
  | aceptadaPorSilencioPositivo
  | enTramite
  deriving DecidableEq, Repr, BEq

inductive RecursoAdministradoIESSArt51 where
  | recursosSeguroUniversalArt4
  | recursosSeguroCampesinoArt5
  deriving DecidableEq, Repr, BEq

inductive ConceptoFondoPresupuestarioArt59 where
  | ingresosAportesYContribuciones
  | ingresosRendimientosReservas
  | egresosCompraServiciosYPrestaciones
  | egresosGastosPersonalYObligaciones
  deriving DecidableEq, Repr, BEq

inductive InversionPrivativaIESSArt62 where
  | prestamosHipotecarios
  | prestamosQuirografarios
  | colocacionesMenoresBeneficiarios
  | monteDePiedad
  | descuentoTitulosHipotecarios
  | bienesRaicesPensionesSolidarias
  deriving DecidableEq, Repr, BEq

inductive TipoPrestamoHipotecarioArt62_1 where
  | adquisicionOConstruccionVivienda
  | remodelacionAmpliacionMejoramiento
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1.1–102)
-- ============================================================================

/-- Art. 1.1 LSS: publicación anual de estados financieros dentro de los primeros `30` días del
    ejercicio fiscal y acceso público de aportantes sin reserva salvo excepciones legales. -/
def plazoPublicacionEstadosDiasArt1_1 : Dias := ⟨30⟩

def transparenciaAccesoIESSValidoArt1_1
    (diasTranscurridosEjercicio : Dias)
    (estadosPublicados esAportante solicitudMotivada excepcionLegal : Bool) : Bool :=
  estadosPublicados &&
  decide (diasTranscurridosEjercicio.valor ≤ plazoPublicacionEstadosDiasArt1_1.valor) &&
  (if esAportante then solicitudMotivada && !excepcionLegal else !excepcionLegal)

/-- Art. 3 LSS: cobertura de contingencias en Seguro Universal Obligatorio y Seguro Social Campesino. -/
def contingenciaCubiertaArt3
    (esCampesino esJefeFamilia : Bool) (c : ContingenciaSeguroUniversalArt3) : Bool :=
  if !esCampesino then true
  else match c with
    | .enfermedad => true
    | .maternidad => true
    | .vejez => esJefeFamilia
    | .muerte => esJefeFamilia
    | .invalidezYDiscapacidad => esJefeFamilia
    | _ => false

/-- Art. 4 LSS: validez de una fuente de financiamiento del Seguro Universal Obligatorio. -/
def esFuenteFinanciamientoSUOArt4 (f : FuenteFinanciamientoSUOArt4) : Bool :=
  match f with
  | .aportacionIndividual => true
  | .aportacionPatronalCodigoTrabajo => true
  | .aportacionPatronalServicioCivil => true
  | .contribucionEstado => true
  | .reservasSolidaridadIntergeneracional => true
  | .cuentasAhorroIndividual => true
  | .dividendosDeudaPublicaYPrivada => true
  | .dividendosDeudaGobiernoNacional => true
  | .rentasPropiedadesYAcciones => true
  | .enajenacionActivos => true
  | .ingresosServiciosMedicos => true
  | .leyesEspeciales => true
  | .herenciasLegadosDonaciones => true

/-- Art. 5 LSS: validez de una fuente de financiamiento del Seguro Social Campesino. -/
def esFuenteFinanciamientoSSCArt5 (f : FuenteFinanciamientoSSCArt5) : Bool :=
  match f with
  | .aporteSolidario => true
  | .contribucionSegurosPublicosYPrivados => true
  | .aporteDiferenciadoCampesino => true
  | .contribucionEstadoDependientes => true
  | .asignacionesEjecutiva => true

/-- Art. 6 LSS: creación de nuevas prestaciones requiere financiamiento actuarial (Art. 369 CRE)
    y dictamen presupuestario favorable de finanzas si exige contribución del Estado. -/
def nuevaPrestacionValidaArt6
    (estudioActuarialYFinanciamiento requiereContribucionEstado dictamenFavorableFinanzas : Bool) : Bool :=
  estudioActuarialYFinanciamiento && (!requiereContribucionEstado || dictamenFavorableFinanzas)

/-- Art. 7 LSS: protección asistencial a discapacitados no afiliados financiada exclusivamente por el Estado. -/
def proteccionDiscapacitadoNoAfiliadoValidaArt7
    (esAfiliado financiadaExclusivamentePorEstado : Bool) : Bool :=
  !esAfiliado && financiadaExclusivamentePorEstado

/-- Art. 8 LSS: prohibición de contribuciones o beneficios extraños sin financiamiento; prohibición
    de devolución de aportes salvo fallecimiento sin cumplir períodos ni causar viudedad/orfandad. -/
def contribucionOBeneficioPermitidoArt8 (previstoEnLey tieneFinanciamiento : Bool) : Bool :=
  previstoEnLey && tieneFinanciamiento

def devolucionAportesPermitidaArt8
    (fallecioAfiliado cumplioPeriodosPrevios causaViudedadUOrfandad : Bool) : Bool :=
  fallecioAfiliado && !cumplioPeriodosPrevios && !causaViudedadUOrfandad

/-- Art. 10 LSS: reglas de protección y exclusión; orfandad cubierta contra enfermedad hasta los `18` años. -/
def edadMaximaEnfermedadOrfandadAniosArt10 : Anios := ⟨18⟩

def coberturaContingenciaSujetoArt10
    (sujeto : SujetoAseguramientoArt10) (cont : ContingenciaSeguroUniversalArt3)
    (edadBeneficiario : Anios) : Bool :=
  match sujeto with
  | .trabajadorDependiente => true
  | .afiliadoVoluntarioSinDependencia =>
      match cont with
      | .cesantia => false
      | .seguroDesempleo => false
      | _ => true
  | .afiliadoCampesinoNoJefe =>
      match cont with
      | .enfermedad => true
      | .maternidad => true
      | _ => false
  | .jefeFamiliaCampesina =>
      match cont with
      | .enfermedad => true
      | .maternidad => true
      | .vejez => true
      | .muerte => true
      | .invalidezYDiscapacidad => true
      | _ => false
  | .jubilado =>
      match cont with
      | .enfermedad => true
      | _ => false
  | .beneficiarioOrfandad =>
      match cont with
      | .enfermedad => decide (edadBeneficiario.valor ≤ edadMaximaEnfermedadOrfandadAniosArt10.valor)
      | _ => false
  | .beneficiarioViudez =>
      match cont with
      | .enfermedad => true
      | .maternidad => true
      | _ => false
  | .jefaDeHogar =>
      match cont with
      | .enfermedad => true
      | .maternidad => true
      | _ => false
  | .trabajoNoRemuneradoHogar =>
      match cont with
      | .vejez => true
      | .muerte => true
      | .invalidezYDiscapacidad => true
      | _ => false

/-- Art. 12 LSS: determinación objetiva de la materia gravada respetando los límites máximos de imposición. -/
def integraMateriaGravadaArt12
    (principio : PrincipioMateriaGravadaArt12)
    (formaParteCalculoPrestaciones superaLimiteMaximoImposicion : Bool) : Bool :=
  match principio with
  | .congruencia => formaParteCalculoPrestaciones
  | .hechoGenerador => formaParteCalculoPrestaciones
  | .determinacionObjetiva => formaParteCalculoPrestaciones && !superaLimiteMaximoImposicion

/-- Art. 13 LSS: aplicación anual de la Base Presuntiva de Aportación (BPA) para afiliados sin
    relación de dependencia con ingreso de difícil determinación. -/
def aplicaBasePresuntivaAportacionArt13
    (sinRelacionDependencia ingresoDificilDeterminacion : Bool) : Bool :=
  sinRelacionDependencia && ingresoDificilDeterminacion

/-- Art. 14 LSS: tope máximo de `20 %` (`2000` bps) de la retribución monetaria gravada para las
    exenciones de los numerales 1 al 5. -/
def topeExencionMateriaGravadaBpsArt14 : PuntosBase := ⟨2000⟩

def sumaExenciones1a5EnTopeArt14
    (retribucionMonetariaGravada exenciones1a5 : CentavosUSD) : Bool :=
  retribucionMonetariaGravada.valor > 0 &&
  decide (exenciones1a5.valor * 10000 ≤ retribucionMonetariaGravada.valor * topeExencionMateriaGravadaBpsArt14.valor)

/-- Art. 15 LSS: aporte diferenciado de la familia campesina entre `2 %` (`200` bps) y `3 %` (`300` bps)
    de la fracción del salario mínimo de aportación. -/
def minAporteCampesinoBpsArt15 : PuntosBase := ⟨200⟩
def maxAporteCampesinoBpsArt15 : PuntosBase := ⟨300⟩

def aporteCampesinoEnRangoArt15 (tasaBps : PuntosBase) : Bool :=
  decide (tasaBps.valor ≥ minAporteCampesinoBpsArt15.valor &&
          tasaBps.valor ≤ maxAporteCampesinoBpsArt15.valor)

/-- Art. 15.1 LSS: acumulación de períodos de aportación y aplicación de la fórmula más favorable. -/
def pensionMasFavorableArt15_1 (formulaSUO formulaSSC : CentavosUSD) : CentavosUSD :=
  ⟨Nat.max formulaSUO.valor formulaSSC.valor⟩

/-- Art. 16 LSS: inembargabilidad de prestaciones (salvo alimentos o deudas al IESS) y exoneración
    tributaria en importación médica con autorización previa del Consejo Directivo. -/
def retencionPrestacionPermitidaArt16 (alimentosPorLey obligacionConIESS : Bool) : Bool :=
  alimentosPorLey || obligacionConIESS

def exoneracionImportacionIESSValidaArt16
    (esEquipoOFarmacoMedico autorizacionPreviaConsejo : Bool) : Bool :=
  esEquipoOFarmacoMedico && autorizacionPreviaConsejo

/-- Art. 19 LSS: administración directa por el IESS de afiliación y recaudación. -/
def administracionAfiliacionYRecaudacionValidaArt19 (administradoPorIESS : Bool) : Bool :=
  administradoPorIESS

/-- Art. 24 LSS: Auditoría Interna: período de `4` años y prohibición de haber laborado en áreas
    auditadas dentro de los `5` años anteriores a la designación; sin intervención ejecutiva. -/
def periodoAuditorInternoAniosArt24 : Anios := ⟨4⟩
def carenciaAuditorInternoAniosArt24 : Anios := ⟨5⟩

def auditorInternoElegibleArt24
    (tituloYExperienciaAuditor intervieneEnEjecucion hizoFuncionEnArea : Bool)
    (aniosDesdeFuncionEnArea periodoDesignado : Anios) : Bool :=
  tituloYExperienciaAuditor &&
  !intervieneEnEjecucion &&
  decide (periodoDesignado.valor == periodoAuditorInternoAniosArt24.valor) &&
  (!hizoFuncionEnArea || decide (aniosDesdeFuncionEnArea.valor > carenciaAuditorInternoAniosArt24.valor))

/-- Art. 25 LSS: expedición del Reglamento Orgánico Funcional y de Carrera por el Consejo Directivo. -/
def reglamentoInternoIESSValidoArt25 (expedidoPorConsejoDirectivo : Bool) : Bool :=
  expedidoPorConsejoDirectivo

/-- Art. 27 LSS: plazos anuales de aprobación presupuestaria (31 dic), estados financieros
    semestrales (30 mar y 30 sep) e informe anual de situación general (31 jul). -/
def mesPresupuestoAnualArt27 : Nat := 12
def diaPresupuestoAnualArt27 : Nat := 31
def mesEstadosFinancieros1Art27 : Nat := 3
def mesEstadosFinancieros2Art27 : Nat := 9
def diaEstadosFinancierosArt27 : Nat := 30
def mesInformeAnualArt27 : Nat := 7
def diaInformeAnualArt27 : Nat := 31

def presupuestoAnualEnPlazoArt27 (mes dia : Nat) : Bool :=
  decide (mes > 0 && mes ≤ mesPresupuestoAnualArt27 && dia > 0 && dia ≤ diaPresupuestoAnualArt27)

def estadosSemestralesEnPlazoArt27 (esSegundoSemestre : Bool) (mes dia : Nat) : Bool :=
  let mesLim := if esSegundoSemestre then mesEstadosFinancieros2Art27 else mesEstadosFinancieros1Art27
  decide (mes > 0 && (mes < mesLim || (mes == mesLim && dia > 0 && dia ≤ diaEstadosFinancierosArt27)))

def informeAnualEnPlazoArt27 (mes dia : Nat) : Bool :=
  decide (mes > 0 && (mes < mesInformeAnualArt27 || (mes == mesInformeAnualArt27 && dia > 0 && dia ≤ diaInformeAnualArt27)))

/-- Art. 28 LSS: Consejo Directivo integrado por `3` miembros, período de `4` años, `1` reelección,
    y quórum de instalación de al menos `2` vocales. -/
def totalMiembrosConsejoArt28 : Nat := 3
def duracionPeriodoConsejoAniosArt28 : Anios := ⟨4⟩
def maxReeleccionesConsejoArt28 : Nat := 1
def quorumInstalacionConsejoArt28 : Nat := 2

def integracionYQuorumConsejoArt28
    (numMiembros : Nat) (periodoAnios : Anios) (reeleccionesPrevias presentes : Nat) : Bool :=
  decide (numMiembros == totalMiembrosConsejoArt28) &&
  decide (periodoAnios.valor == duracionPeriodoConsejoAniosArt28.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesConsejoArt28) &&
  decide (presentes ≥ quorumInstalacionConsejoArt28 && presentes ≤ totalMiembrosConsejoArt28)

/-- Art. 28.2 LSS: dedicación a tiempo completo de miembros del Consejo Directivo (salvo docencia
    universitaria) y remoción previo examen especial de Contraloría. -/
def ejercicioYRemocionConsejoValidoArt28_2
    (tiempoCompleto otroCargoNoDocente comparecePersonalmente
     enProcesoRemocion examenContraloriaPrevio : Bool) : Bool :=
  tiempoCompleto && !otroCargoNoDocente && comparecePersonalmente &&
  (!enProcesoRemocion || examenContraloriaPrevio)

/-- Art. 28.3 LSS: quórum de instalación del Consejo Directivo fijado en mínimo `3` miembros. -/
def quorumInstalacionConsejoArt28_3 : Nat := 3

def quorumValidoArt28_3 (presentes : Nat) : Bool :=
  decide (presentes ≥ quorumInstalacionConsejoArt28_3)

/-- Art. 29 LSS: requisitos del Consejo Directivo (`10` años de experiencia) e inhabilidades taxativas. -/
def experienciaMinimaConsejoAniosArt29 : Anios := ⟨10⟩

def miembroConsejoElegibleArt29
    (derechosPoliticos tituloProfesional : Bool) (aniosExperiencia : Anios)
    (funcionarioIESS sentenciadoDefraudacion morosoIESS interesAseguradora inhabilitadoJudicial : Bool) : Bool :=
  derechosPoliticos && tituloProfesional &&
  decide (aniosExperiencia.valor ≥ experienciaMinimaConsejoAniosArt29.valor) &&
  !funcionarioIESS && !sentenciadoDefraudacion && !morosoIESS &&
  !interesAseguradora && !inhabilitadoJudicial

/-- Art. 30 LSS: representación legal y coactiva del Director General o por delegación al Director Provincial. -/
def ejercicioCoactivaYRepresentacionArt30 (esDirectorGeneral delegadoADirectorProvincial : Bool) : Bool :=
  esDirectorGeneral || delegadoADirectorProvincial

/-- Art. 32 LSS: el Director General actúa como secretario del Consejo Directivo con voz y sin voto. -/
def actuacionDirectorGeneralEnConsejoArt32 (esSecretario tieneVoz tieneVoto : Bool) : Bool :=
  esSecretario && tieneVoz && !tieneVoto

/-- Art. 33 LSS: poderes especiales del Director General fuera de competencia requieren autorización
    previa del Consejo Directivo. -/
def poderEspecialDirectorGeneralValidoArt33 (dentroCompetencia autorizacionPreviaConsejo : Bool) : Bool :=
  dentroCompetencia || autorizacionPreviaConsejo

/-- Art. 34 LSS: causales de destitución del Director General, incluyendo contratos con vínculos
    familiares hasta el `4`to grado de consanguinidad o `2`do de afinidad. -/
def maxGradoConsanguinidadContratoArt34 : Nat := 4
def maxGradoAfinidadContratoArt34 : Nat := 2

def incurreCausalDestitucionDGArt34
    (incumpleDeberes autoLlamamientoJuicioDelito ocultaHechos actosIndignos
     retardaDespacho proselitismoPolitico : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let vinculoConsang := gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadContratoArt34
  let vinculoAfin := gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadContratoArt34
  incumpleDeberes || autoLlamamientoJuicioDelito || ocultaHechos || actosIndignos ||
  retardaDespacho || proselitismoPolitico || vinculoConsang || vinculoAfin

/-- Art. 36 LSS: competencia del Director Provincial dentro de su circunscripción territorial. -/
def actuacionDirectorProvincialEnCircunscripcionArt36 (dentroCircunscripcion : Bool) : Bool :=
  dentroCircunscripcion

/-- Art. 37 LSS: requisitos del Director Provincial: título, ejercicio en los `5` años anteriores y
    prohibición de otro cargo salvo docencia universitaria. -/
def experienciaRequeridaDirectorProvincialAniosArt37 : Anios := ⟨5⟩

def directorProvincialElegibleArt37
    (derechosPoliticos tituloProfesional otroCargoNoDocente : Bool) (aniosExperienciaReciente : Anios) : Bool :=
  derechosPoliticos && tituloProfesional && !otroCargoNoDocente &&
  decide (aniosExperienciaReciente.valor ≥ experienciaRequeridaDirectorProvincialAniosArt37.valor)

/-- Art. 38 LSS: formulación de proforma presupuestaria provincial hasta el 30 de agosto (`mes ≤ 8, dia ≤ 30`). -/
def mesLimiteProformaProvincialArt38 : Nat := 8
def diaLimiteProformaProvincialArt38 : Nat := 30

def proformaProvincialEnPlazoArt38 (mes dia : Nat) : Bool :=
  decide (mes > 0 && (mes < mesLimiteProformaProvincialArt38 ||
         (mes == mesLimiteProformaProvincialArt38 && dia > 0 && dia ≤ diaLimiteProformaProvincialArt38)))

/-- Art. 39 LSS: causales de destitución del Director Provincial idénticas al Art. 34. -/
def incurreCausalDestitucionDPArt39
    (incumpleDeberes autoLlamamientoJuicioDelito ocultaHechos actosIndignos
     retardaDespacho proselitismoPolitico : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  incurreCausalDestitucionDGArt34
    incumpleDeberes autoLlamamientoJuicioDelito ocultaHechos actosIndignos
    retardaDespacho proselitismoPolitico gradoConsanguinidad gradoAfinidad

/-- Art. 40 LSS: competencia de la Comisión Nacional de Apelaciones sobre derechos de asegurados y
    obligaciones de empleadores. -/
def competenciaComisionNacionalApelacionesArt40
    (sobreDerechosAseguradosOObligacionesEmpleadores : Bool) : Bool :=
  sobreDerechosAseguradosOObligacionesEmpleadores

/-- Art. 41 LSS: término de `8` días para apelar y plazo máximo de `90` días para resolver (bajo
    aceptación tácita del reclamo). Actos médicos solo apelables en prestaciones en dinero. -/
def terminoApelacionDiasArt41 : Dias := ⟨8⟩
def plazoResolucionApelacionDiasArt41 : Dias := ⟨90⟩

def apelacionAdmisibleArt41
    (esActoAtencionMedica sobrePrestacionEnDinero : Bool) (diasHabilesDesdeNotif : Dias) : Bool :=
  (!esActoAtencionMedica || sobrePrestacionEnDinero) &&
  decide (diasHabilesDesdeNotif.valor ≤ terminoApelacionDiasArt41.valor)

def estadoResolucionApelacionArt41 (diasTranscurridos : Dias) (resuelta : Bool) : EstadoApelacionArt41 :=
  if resuelta && diasTranscurridos.valor ≤ plazoResolucionApelacionDiasArt41.valor then .resueltaEnPlazo
  else if diasTranscurridos.valor > plazoResolucionApelacionDiasArt41.valor && !resuelta then .aceptadaPorSilencioPositivo
  else if resuelta then .resueltaEnPlazo
  else .enTramite

/-- Art. 42 LSS: Comisión Nacional de Apelaciones: `3` abogados con `15` años de experiencia, tiempo
    completo, designación unánime del Consejo Directivo. -/
def miembrosComisionNacionalArt42 : Nat := 3
def experienciaMinimaComisionNacionalAniosArt42 : Anios := ⟨15⟩

def integracionComisionNacionalValidaArt42
    (numMiembros : Nat) (minExperienciaAnios : Anios)
    (designacionUnanime tiempoCompleto otroCargoNoDocente : Bool) : Bool :=
  decide (numMiembros == miembrosComisionNacionalArt42) &&
  decide (minExperienciaAnios.valor ≥ experienciaMinimaComisionNacionalAniosArt42.valor) &&
  designacionUnanime && tiempoCompleto && !otroCargoNoDocente

/-- Art. 43 LSS: competencia en primera instancia de la Comisión Provincial de Prestaciones y Controversias. -/
def competenciaComisionProvincialArt43 (denegacionPrestacionDinero reclamoEmpleador : Bool) : Bool :=
  denegacionPrestacionDinero || reclamoEmpleador

/-- Art. 44 LSS: Comisión Provincial: `3` abogados con `10` años de experiencia, tiempo completo,
    designación por Director Provincial. -/
def miembrosComisionProvincialArt44 : Nat := 3
def experienciaMinimaComisionProvincialAniosArt44 : Anios := ⟨10⟩

def integracionComisionProvincialValidaArt44
    (numMiembros : Nat) (minExperienciaAnios : Anios)
    (designadoPorDirectorProvincial tiempoCompleto otroCargoNoDocente : Bool) : Bool :=
  decide (numMiembros == miembrosComisionProvincialArt44) &&
  decide (minExperienciaAnios.valor ≥ experienciaMinimaComisionProvincialAniosArt44.valor) &&
  designadoPorDirectorProvincial && tiempoCompleto && !otroCargoNoDocente

/-- Art. 45 LSS: subordinación técnica de la Dirección Actuarial al Consejo Directivo. -/
def directorActuarialValidoArt45 (subordinadoAConsejo designadoPorConsejo : Bool) : Bool :=
  subordinadoAConsejo && designadoPorConsejo

/-- Art. 49 LSS: separación de fondos y reservas entre seguros y respecto del patrimonio del IESS. -/
def usoFondosSeparadosPermitidoArt49
    (mismoSeguroParaElQueFueCreado separadoDelPatrimonioIESS : Bool) : Bool :=
  mismoSeguroParaElQueFueCreado && separadoDelPatrimonioIESS

/-- Art. 50 LSS: separación contable obligatoria entre fondos propios del IESS y fondos del seguro universal. -/
def contabilidadSeparadaIESSValidaArt50 (muestraFondosPropiosYSUOSeparados : Bool) : Bool :=
  muestraFondosPropiosYSUOSeparados

/-- Art. 52 LSS: tope máximo de gastos administrativos en el `3 %` (`300` bps) de los ingresos del
    Fondo Presupuestario del seguro universal obligatorio. -/
def topeGastosAdministrativosBpsArt52 : PuntosBase := ⟨300⟩

def gastoAdministrativoEnTopeArt52
    (ingresosFondoPresupuestario gastoAdministrativo : CentavosUSD) : Bool :=
  ingresosFondoPresupuestario.valor > 0 &&
  decide (gastoAdministrativo.valor * 10000 ≤
          ingresosFondoPresupuestario.valor * topeGastosAdministrativosBpsArt52.valor)

/-- Art. 53 LSS: liquidación definitiva del Presupuesto Consolidado hasta el 31 de marzo (`mes ≤ 3, dia ≤ 31`)
    del año siguiente al ejercicio fiscal. -/
def mesLimiteLiquidacionPresupuestoArt53 : Nat := 3
def diaLimiteLiquidacionPresupuestoArt53 : Nat := 31

def liquidacionPresupuestoEnPlazoArt53 (anioPresupuesto anioLiquidacion mes dia : Nat) : Bool :=
  decide (anioLiquidacion == anioPresupuesto + 1 && mes > 0 &&
         (mes < mesLimiteLiquidacionPresupuestoArt53 ||
         (mes == mesLimiteLiquidacionPresupuestoArt53 && dia > 0 && dia ≤ diaLimiteLiquidacionPresupuestoArt53)))

/-- Art. 54 LSS: prohibición de déficit corriente estimado (egresos corrientes ≤ ingresos estimados). -/
def proformaEquilibradaArt54 (egresosEstimados ingresosEstimados : CentavosUSD) : Bool :=
  decide (egresosEstimados.valor ≤ ingresosEstimados.valor)

/-- Art. 55 LSS: proforma elaborada en septiembre (`mes = 9`) por Director General, con informe de
    Finanzas y aprobación del Consejo Directivo. -/
def mesElaboracionProformaArt55 : Nat := 9

def elaboracionProformaValidaArt55
    (mesElaboracion : Nat) (informeFinanzas aprobadoPorConsejo : Bool) : Bool :=
  decide (mesElaboracion == mesElaboracionProformaArt55) && informeFinanzas && aprobadoPorConsejo

/-- Art. 56 LSS: requisitos de compromiso y pago en ejecución presupuestaria. -/
def ejecucionGastoValidaArt56
    (actoExpreso partidaEspecifica saldoDisponible obligacionExigible : Bool) : Bool :=
  actoExpreso && partidaEspecifica && saldoDisponible && obligacionExigible

/-- Art. 57 LSS: control presupuestario previo, concurrente y auditoría operacional posterior. -/
def controlPresupuestarioCompletoArt57 (previo concurrente auditoriaPosterior : Bool) : Bool :=
  previo && concurrente && auditoriaPosterior

/-- Art. 58 LSS: responsabilidad administrativa, civil y penal en la gestión presupuestaria. -/
def sujetoResponsabilidadPresupuestariaArt58 (esAutoridadOFuncionarioEjecutor : Bool) : Bool :=
  esAutoridadOFuncionarioEjecutor

/-- Art. 60 LSS: separación de roles entre formulación (Director Administradora), aprobación (Consejo),
    control previo (ordenadores) y control posterior (Auditoría Interna). -/
def competenciaPresupuestariaAdministradoraArt60
    (formulacionPorAdministradora aprobacionPorConsejo controlPrevioPorOrdenador auditoriaPorInterna : Bool) : Bool :=
  formulacionPorAdministradora && aprobacionPorConsejo && controlPrevioPorOrdenador && auditoriaPorInterna

/-- Art. 61 LSS: prohibición absoluta al Banco Central del Ecuador de inmovilizar depósitos del IESS. -/
def inmovilizacionDepositosIESSPorBCEPermitidaArt61
    (esBancoCentral inmovilizaDepositosIESS : Bool) : Bool :=
  !(esBancoCentral && inmovilizaDepositosIESS)

/-- Art. 62.1 LSS: préstamos hipotecarios: tasa ≥ tasa actuarial; plazo hasta `25` años (adquisición)
    o `15` años (remodelación); sin mora ni calificación D/E; solución patronal en `30` días;
    vencimiento anticipado por incumplimiento de `3` o más cuotas mensuales. -/
def plazoMaxHipotecarioAdquisicionAniosArt62_1 : Anios := ⟨25⟩
def plazoMaxHipotecarioRemodelacionAniosArt62_1 : Anios := ⟨15⟩
def plazoMoraPatronalHipotecarioDiasArt62_1 : Dias := ⟨30⟩
def cuotasVencimientoAnticipadoHipotecarioArt62_1 : Nat := 3

def prestamoHipotecarioValidoArt62_1
    (tipo : TipoPrestamoHipotecarioArt62_1)
    (tasaPrestamoBps tasaActuarialBps : PuntosBase)
    (plazoAnios : Anios)
    (tieneMoraPersonal : Dias) (tieneMoraPatronalSinConvenio : Bool) (diasMoraPatronal : Dias)
    (calificacionBuroDoE tieneSeguroDesgravamen : Bool) : Bool :=
  let plazoMax := match tipo with
    | .adquisicionOConstruccionVivienda => plazoMaxHipotecarioAdquisicionAniosArt62_1.valor
    | .remodelacionAmpliacionMejoramiento => plazoMaxHipotecarioRemodelacionAniosArt62_1.valor
  let moraPersonalOk := decide (tieneMoraPersonal.valor == 0)
  let moraPatronalOk := !tieneMoraPatronalSinConvenio || decide (diasMoraPatronal.valor ≤ plazoMoraPatronalHipotecarioDiasArt62_1.valor)
  decide (tasaPrestamoBps.valor ≥ tasaActuarialBps.valor) &&
  decide (plazoAnios.valor > 0 && plazoAnios.valor ≤ plazoMax) &&
  moraPersonalOk && moraPatronalOk && !calificacionBuroDoE && tieneSeguroDesgravamen

def vencimientoAnticipadoHipotecarioArt62_1 (cuotasImpagas : Nat) : Bool :=
  decide (cuotasImpagas ≥ cuotasVencimientoAnticipadoHipotecarioArt62_1)

/-- Art. 62.2 LSS: exención tributaria en préstamos hipotecarios salvo tributos seccionales autónomos. -/
def exentoImpuestoHipotecarioIESSArt62_2 (esImpuestoSeccionalAutonomo : Bool) : Bool :=
  !esImpuestoSeccionalAutonomo

/-- Art. 63 LSS: préstamos quirografarios: mínimo `36` imposiciones (para afiliados), hasta `60` SBU,
    plazo máximo `5` años, cero comisiones adicionales y sin exclusión por edad. -/
def minImposicionesQuirografarioMesesArt63 : Meses := ⟨36⟩
def maxMontoQuirografarioSBUArt63 : SBU := ⟨60⟩
def plazoMaxQuirografarioAniosArt63 : Anios := ⟨5⟩

def prestamoQuirografarioValidoArt63
    (esPensionistaOIntegrado : Bool) (imposiciones : Meses)
    (monto : SBU) (plazo : Anios) (comisionAdicional : CentavosUSD) : Bool :=
  (esPensionistaOIntegrado || decide (imposiciones.valor ≥ minImposicionesQuirografarioMesesArt63.valor)) &&
  decide (monto.cantidad > 0 && monto.cantidad ≤ maxMontoQuirografarioSBUArt63.cantidad) &&
  decide (plazo.valor > 0 && plazo.valor ≤ plazoMaxQuirografarioAniosArt63.valor) &&
  decide (comisionAdicional.valor == 0)

/-- Art. 64 LSS: adquisición y conservación de bienes raíces según reglamento y derecho común. -/
def adquisicionBienRaizIESSValidaArt64 (cumpleReglamentoConsejo cumpleDerechoComun : Bool) : Bool :=
  cumpleReglamentoConsejo && cumpleDerechoComun

/-- Art. 65 LSS: prohibición de venta directa; enajenación de inmuebles únicamente por subasta pública. -/
def enajenacionInmuebleIESSValidaArt65 (esSubastaPublica : Bool) : Bool :=
  esSubastaPublica

/-- Art. 66 LSS: informes trimestrales (`3` meses) sobre ejecución y resultados de inversiones. -/
def periodicidadInformeInversionesMesesArt66 : Meses := ⟨3⟩

def informeInversionesEnPlazoArt66 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeInversionesMesesArt66.valor)

/-- Art. 67 LSS: representación del IESS en juntas societarias por Director General o Subdirector
    delegado, mientras se mantenga en el cargo. -/
def representacionJuntaIESSValidaArt67
    (enFuncionesEnIESS esDirectorGeneral subdirectorConCartaPoder : Bool) : Bool :=
  enFuncionesEnIESS && (esDirectorGeneral || subdirectorConCartaPoder)

/-- Art. 68 LSS: apertura de sucursales del Monte de Piedad condicionada a informes técnicos. -/
def aperturaMontePiedadValidaArt68
    (determinadoPorDG informeFactibilidadYRentabilidad : Bool) : Bool :=
  determinadoPorDG && informeFactibilidadYRentabilidad

/-- Art. 69 LSS: descuento de títulos hipotecarios condicionado a certificación de carencia de vivienda propia. -/
def descuentoTituloHipotecarioValidoArt69
    (certificadoSinViviendaPropia entidadCalificada : Bool) : Bool :=
  certificadoSinViviendaPropia && entidadCalificada

/-- Art. 70 LSS: inembargabilidad de inmuebles adquiridos con préstamo del IESS salvo créditos al IESS
    o gravámenes autorizados expresamente por el Director General o Provincial. -/
def embargoOGravamenInmuebleIESSPermitidoArt70
    (esCreditoIESS autorizacionExpresaDirectorIESS : Bool) : Bool :=
  esCreditoIESS || autorizacionExpresaDirectorIESS

/-- Art. 71 LSS: prohibición de conceder préstamos al Gobierno Central, seccionales o terceros no afiliados. -/
def prestamoPermitidoPorDestinoArt71 (esInversionPrivativaAAfiliadoOPensionista : Bool) : Bool :=
  esInversionPrivativaAAfiliadoOPensionista

/-- Art. 72 LSS: recaudación global y acreditación exacta a cada Fondo Presupuestario. -/
def acreditacionRecaudacionGlobalArt72 (respetaPorcentajesCadaSeguro : Bool) : Bool :=
  respetaPorcentajesCadaSeguro

/-- Art. 74 LSS: transferencia automática de aportes públicos por el BCE en plazo de `15` días
    posteriores al mes correspondiente. -/
def plazoTransferenciaAportesPublicosDiasArt74 : Dias := ⟨15⟩

def transferenciaAportesPublicosEnPlazoArt74
    (diasPosterioresAlMes : Dias) (sinAfectacionFuncionarios : Bool) : Bool :=
  sinAfectacionFuncionarios &&
  decide (diasPosterioresAlMes.valor ≤ plazoTransferenciaAportesPublicosDiasArt74.valor)

/-- Art. 75 LSS: responsabilidad solidaria de patronos privados y sus mandatarios durante y después del mandato. -/
def responsabilidadSolidariaPatronalArt75 (esPatronoOMandatarioPeriodoMora : Bool) : Bool :=
  esPatronoOMandatarioPeriodoMora

/-- Art. 76 LSS: suspensión de cesantía y fondos de reserva mientras existan glosas impagas no absueltas. -/
def cesantiaYFondoReservaHabilitadosConGlosaArt76
    (tieneGlosa glosaPagada sentenciaAbsolutoriaEjecutoriada : Bool) : Bool :=
  !tieneGlosa || glosaPagada || sentenciaAbsolutoriaEjecutoriada

/-- Art. 77 LSS: prohibición de cancelar cauciones fiscales sin informe previo del Director Provincial del IESS. -/
def cancelacionCaucionPorCGEValidaArt77
    (informePrevioDirectorProvincial obligacionesIESSCubiertas : Bool) : Bool :=
  informePrevioDirectorProvincial && obligacionesIESSCubiertas

/-- Art. 79 LSS: nulidad de pago o transacción directa al trabajador sobre aportes, salvo excepción del CT. -/
def pagoDirectoAportesTrabajadorValidoArt79 (excepcionCodigoTrabajo : Bool) : Bool :=
  excepcionCodigoTrabajo

/-- Art. 80 LSS: consecuencias de afiliación fraudulenta (multa de aportes, reembolso, vencimiento préstamos). -/
def sancionAfiliacionFraudulentaAplicaArt80 (afiliacionFraudulenta : Bool) : Bool :=
  afiliacionFraudulenta

/-- Art. 81 LSS: competencia de la Comisión Provincial de Prestaciones para declarar afiliación fraudulenta. -/
def competenciaDeclararFraudeAfiliacionArt81 (esComisionProvincial : Bool) : Bool :=
  esComisionProvincial

/-- Art. 82 LSS: obligación patronal de retener sueldos para pago de créditos del IESS y BIESS. -/
def retencionCreditosIESSBiessObligatoriaArt82 (requerimientoIESSOBiess : Bool) : Bool :=
  requerimientoIESSOBiess

/-- Art. 83 LSS: derecho patronal a descontar aportes personales atrasados hasta en el pago siguiente
    o subsiguiente (máximo `2` pagos posteriores). -/
def maxPagosPosterioresDescuentoArt83 : Nat := 2

def patronoPuedeDescontarAporteAtrasadoArt83 (pagosPosterioresTranscurridos : Nat) : Bool :=
  decide (pagosPosterioresTranscurridos ≤ maxPagosPosterioresDescuentoArt83)

/-- Art. 84 LSS: recepción facultativa de planillas parciales en casos calificados por Dirección Provincial. -/
def planillaParcialPermitidaArt84 (casoCalificado autorizadoDireccionProvincial : Bool) : Bool :=
  casoCalificado && autorizadoDireccionProvincial

/-- Art. 85 LSS: bancos depositarios públicos deben entregar valores en `48` horas; mora genera recargo
    de tasa interbancaria más `5` puntos porcentuales (`500` bps). -/
def terminoEntregaBancoDepositarioHorasArt85 : Horas := ⟨48⟩
def recargoIncumplimientoBancoBpsArt85 : PuntosBase := ⟨500⟩

def entregaBancoEnTerminoArt85 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ terminoEntregaBancoDepositarioHorasArt85.valor)

def tasaMoraBancoBpsArt85 (tasaInterbancariaBps : PuntosBase) : PuntosBase :=
  ⟨tasaInterbancariaBps.valor + recargoIncumplimientoBancoBpsArt85.valor⟩

/-- Art. 86 LSS: retención en obra pública y prohibición de abonos o devolución de garantía sin
    certificado de pago al IESS. -/
def abonoYDevolucionGarantiaObraPublicaPermitidaArt86
    (certificadoPagoIESS sinMoraNiRetencionPendiente : Bool) : Bool :=
  certificadoPagoIESS && sinMoraNiRetencionPendiente

/-- Art. 87 LSS: exigencia de estar al día en el IESS para planillas de obra pública y actos societarios. -/
def tramitePlanillaOCompaniaPermitidoArt87 (certificadoAlDiaIESS : Bool) : Bool :=
  certificadoAlDiaIESS

/-- Art. 88 LSS: certificado de no mora patronal: emisión en `15` días y vigencia máxima de `30` días. -/
def plazoEmisionCertificadoNoMoraDiasArt88 : Dias := ⟨15⟩
def vigenciaMaxCertificadoNoMoraDiasArt88 : Dias := ⟨30⟩

def certificadoNoMoraValidoArt88 (diasEmision diasDesdeEmision : Dias) (enMora : Bool) : Bool :=
  !enMora &&
  decide (diasEmision.valor ≤ plazoEmisionCertificadoNoMoraDiasArt88.valor) &&
  decide (diasDesdeEmision.valor ≤ vigenciaMaxCertificadoNoMoraDiasArt88.valor)

/-- Art. 89 LSS: interés de mora patronal igual al máximo convencional del BCE más `4` puntos (`400` bps). -/
def incrementoMoraPatronalBpsArt89 : PuntosBase := ⟨400⟩

def tasaInteresMoraPatronalBpsArt89 (tasaMaximaConvencionalBCEBps : PuntosBase) : PuntosBase :=
  ⟨tasaMaximaConvencionalBCEBps.valor + incrementoMoraPatronalBpsArt89.valor⟩

/-- Art. 90 LSS: bloqueo de fondos por CGE a entidades públicas en mora salvo convenio de purga garantizado. -/
def bloqueoFondosEntidadPublicaProcedeArt90
    (enMora convenioPurgaGarantizado : Bool) : Bool :=
  enMora && !convenioPurgaGarantizado

/-- Art. 91 LSS: convenios de purga de mora por fuerza mayor comprobada; exclusión de descuentos de
    préstamos retenidos; cobro coactivo al incumplir `2` o más dividendos. -/
def dividendosImpagosCoactivaPurgaArt91 : Nat := 2

def convenioPurgaAdmisibleArt91 (fuerzaMayorComprobada incluyeDescuentosPrestamos : Bool) : Bool :=
  fuerzaMayorComprobada && !incluyeDescuentosPrestamos

def procedeCoactivaPurgaArt91 (dividendosImpagos : Nat) : Bool :=
  decide (dividendosImpagos ≥ dividendosImpagosCoactivaPurgaArt91)

/-- Art. 92 LSS: autorización de convenios de purga según cuantía por Consejo, DG o Director Provincial. -/
def autorizacionConvenioPurgaValidaArt92 (autoridadCompetenteSegunCuantia : Bool) : Bool :=
  autoridadCompetenteSegunCuantia

/-- Art. 93 LSS: garantías de convenios de purga: hipotecarias o financieras/aseguradoras incondicionales,
    irrevocables y de pago inmediato por valor al menos igual al neto adeudado. -/
def garantiaConvenioPurgaValidaArt93
    (esFinancieraOAseguradora esHipotecaria incondicionalIrrevocableInmediata : Bool)
    (montoGarantia valorNetoObligacion : CentavosUSD) : Bool :=
  (esFinancieraOAseguradora || esHipotecaria) &&
  incondicionalIrrevocableInmediata &&
  decide (montoGarantia.valor ≥ valorNetoObligacion.valor)

/-- Art. 94 LSS: responsabilidad patronal tras `30` días plazo de mora; exención de cobro patronal por
    enfermedad/maternidad/funerales/mortuorio si se paga dentro de `30` días. -/
def plazoGraciaMoraPatronalDiasArt94 : Dias := ⟨30⟩

def cobroResponsabilidadPatronalProcedeArt94 (diasEnMora : Dias) : Bool :=
  decide (diasEnMora.valor > plazoGraciaMoraPatronalDiasArt94.valor)

/-- Art. 95 LSS: inicio de coactiva en `30` días y suspensión únicamente por pago o convenio garantizado. -/
def plazoInicioCoactivaDiasArt95 : Dias := ⟨30⟩

def coactivaEnPlazoYSuspendibleArt95
    (diasDesdeHecho : Dias) (pagoEfectivo convenioGarantizado : Bool) : Bool :=
  decide (diasDesdeHecho.valor ≤ plazoInicioCoactivaDiasArt95.valor) ||
  pagoEfectivo || convenioGarantizado

/-- Art. 96 LSS: obligación del IESS de entregar prestaciones prioritarias aun en mora patronal o estatal. -/
def prestacionObligatoriaAunEnMoraArt96 (cumpleRequisitosLegales : Bool) : Bool :=
  cumpleRequisitosLegales

/-- Art. 97 LSS: solidaridad del sucesor empresarial y emisión de certificado de deudas en `30` días. -/
def plazoCertificadoSucesorEmpresaDiasArt97 : Dias := ⟨30⟩

def certificadoSucesorEnPlazoArt97 (diasDesdeSolicitud : Dias) (sucesorSolidario : Bool) : Bool :=
  sucesorSolidario && decide (diasDesdeSolicitud.valor ≤ plazoCertificadoSucesorEmpresaDiasArt97.valor)

/-- Art. 98 LSS: suspensión de matrícula por Cámara ante mora patronal superior a `90` días. -/
def umbralMoraSuspensionMatriculaDiasArt98 : Dias := ⟨90⟩

def procedeSuspensionMatriculaCamaraArt98
    (diasMoraPatronal : Dias) (peticionEscritaIESS : Bool) : Bool :=
  peticionEscritaIESS && decide (diasMoraPatronal.valor > umbralMoraSuspensionMatriculaDiasArt98.valor)

/-- Art. 99 LSS: análisis trimestral (`3` meses) de mora patronal y castigo contable sin condonación. -/
def periodicidadRevisionMoraMesesArt99 : Meses := ⟨3⟩

def castigoContableMoraValidoArt99
    (mesesDesdeRevision : Meses) (insolvenciaJudicialDeclarada deudaCancelada : Bool) : Bool :=
  decide (mesesDesdeRevision.valor ≤ periodicidadRevisionMoraMesesArt99.valor) &&
  insolvenciaJudicialDeclarada && !deudaCancelada

/-- Art. 100 LSS: prohibición absoluta de exonerar intereses, multas y recargos en convenios. -/
def liquidacionConvenioIncluyeRecargosValidaArt100 (exoneraInteresesOMultas : Bool) : Bool :=
  !exoneraInteresesOMultas

/-- Art. 101 LSS: remoción y responsabilidad civil/pecuniaria por actos ilegales o votos contrarios a la Ley. -/
def responsabilidadPersonalFuncionarioIESSArt101
    (accionUOmisionIlegal contribuyoConVotoResolucionIlegal : Bool) : Bool :=
  accionUOmisionIlegal || contribuyoConVotoResolucionIlegal

/-- Art. 102 LSS: beneficiarios del Seguro General de Salud (afiliado, cónyuge, dependientes hasta `18` años, jubilado). -/
def edadLimiteDependienteSaludAniosArt102 : Anios := ⟨18⟩

def beneficiarioSeguroSaludArt102
    (esAfiliadoOJubilado esConyugeOConviviente esHijoODependiente : Bool)
    (edadDependiente : Anios) : Bool :=
  esAfiliadoOJubilado || esConyugeOConviviente ||
  (esHijoODependiente && decide (edadDependiente.valor ≤ edadLimiteDependienteSaludAniosArt102.valor))

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1-1", categoria := .regla_derrotable, resumen := "Publicación anual de balances en 30 días y acceso público sin reserva salvo excepción legal.", funcionesAsociadas := ["plazoPublicacionEstadosDiasArt1_1", "transparenciaAccesoIESSValidoArt1_1"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Contingencias protegidas en Seguro Universal Obligatorio y Seguro Social Campesino.", funcionesAsociadas := ["ContingenciaSeguroUniversalArt3", "contingenciaCubiertaArt3"] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Catálogo de trece fuentes de financiamiento del seguro universal obligatorio.", funcionesAsociadas := ["FuenteFinanciamientoSUOArt4", "esFuenteFinanciamientoSUOArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Catálogo de cinco fuentes de financiamiento del Seguro Social Campesino.", funcionesAsociadas := ["FuenteFinanciamientoSSCArt5", "esFuenteFinanciamientoSSCArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Criterios reglamentarios y requisito actuarial/presupuestario para nuevas prestaciones.", funcionesAsociadas := ["nuevaPrestacionValidaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Prestación asistencial estatal exclusiva para discapacitados no afiliados.", funcionesAsociadas := ["proteccionDiscapacitadoNoAfiliadoValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Prohibición de prestaciones sin financiamiento y de devolución de aportes salvo muerte sin pensión.", funcionesAsociadas := ["contribucionOBeneficioPermitidoArt8", "devolucionAportesPermitidaArt8"] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Reglas de cobertura y exclusión por tipo de asegurado y límite de 18 años en orfandad.", funcionesAsociadas := ["SujetoAseguramientoArt10", "edadMaximaEnfermedadOrfandadAniosArt10", "coberturaContingenciaSujetoArt10"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Principios de congruencia, hecho generador y determinación objetiva de la materia gravada.", funcionesAsociadas := ["PrincipioMateriaGravadaArt12", "integraMateriaGravadaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Base Presuntiva de Aportación (BPA) anual para afiliados sin relación de dependencia.", funcionesAsociadas := ["aplicaBasePresuntivaAportacionArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Exclusiones de materia gravada y tope del 20 % para exenciones de los numerales 1 al 5.", funcionesAsociadas := ["topeExencionMateriaGravadaBpsArt14", "sumaExenciones1a5EnTopeArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Cálculo sobre materia gravada o BPA y rango 2 %-3 % del aporte campesino.", funcionesAsociadas := ["minAporteCampesinoBpsArt15", "maxAporteCampesinoBpsArt15", "aporteCampesinoEnRangoArt15"] }
  , { unidadId := "art-15-1", categoria := .regla_determinista, resumen := "Totalización de períodos de aporte y aplicación de la fórmula de pensión más favorable.", funcionesAsociadas := ["pensionMasFavorableArt15_1"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Autonomía del IESS, inembargabilidad de prestaciones salvo alimentos/IESS y exoneración de IVA.", funcionesAsociadas := ["retencionPrestacionPermitidaArt16", "exoneracionImportacionIESSValidaArt16"] }
  , { unidadId := "art-17", categoria := .no_operativa, resumen := "Misión declarativa general del IESS respecto de la población urbana y rural.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Principios rectores de organización, descentralización, control y buen gobierno del IESS.", funcionesAsociadas := ["PrincipioOrganizacionIESSArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Administración directa por el IESS de afiliación y recaudación de aportes.", funcionesAsociadas := ["administracionAfiliacionYRecaudacionValidaArt19"] }
  , { unidadId := "art-20", categoria := .definicion, resumen := "Órganos de gobierno y dirección superior del IESS.", funcionesAsociadas := ["OrganoGobiernoIESSArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Órganos de gestión especializados por cada seguro del IESS.", funcionesAsociadas := ["OrganoGestionIESSArt21"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Órganos de reclamación administrativa (Comisión Nacional y Provinciales).", funcionesAsociadas := ["OrganoReclamacionIESSArt22"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Órgano técnico auxiliar del IESS (Dirección Actuarial).", funcionesAsociadas := ["OrganoTecnicoAuxiliarArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Auditoría Interna: período de 4 años, carencia previa de 5 años y prohibición de gestión.", funcionesAsociadas := ["periodoAuditorInternoAniosArt24", "carenciaAuditorInternoAniosArt24", "auditorInternoElegibleArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Competencia del Consejo Directivo para expedir el Reglamento Orgánico y de Carrera.", funcionesAsociadas := ["reglamentoInternoIESSValidoArt25"] }
  , { unidadId := "art-26", categoria := .definicion, resumen := "Misión y naturaleza del Consejo Directivo como órgano máximo de gobierno del IESS.", funcionesAsociadas := ["MisionConsejoDirectivoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Atribuciones del Consejo Directivo y fechas límite (31 dic, 30 mar/sep, 31 jul).", funcionesAsociadas := ["mesPresupuestoAnualArt27", "diaPresupuestoAnualArt27", "presupuestoAnualEnPlazoArt27", "estadosSemestralesEnPlazoArt27", "informeAnualEnPlazoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Integración del Consejo Directivo (3 miembros, 4 años, 1 reelección, quórum de 2).", funcionesAsociadas := ["totalMiembrosConsejoArt28", "duracionPeriodoConsejoAniosArt28", "maxReeleccionesConsejoArt28", "quorumInstalacionConsejoArt28", "integracionYQuorumConsejoArt28"] }
  , { unidadId := "art-28-1", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-28-2", categoria := .regla_derrotable, resumen := "Dedicación a tiempo completo salvo docencia, comparecencia ante Asamblea y examen CGE.", funcionesAsociadas := ["ejercicioYRemocionConsejoValidoArt28_2"] }
  , { unidadId := "art-28-3", categoria := .regla_determinista, resumen := "Regla de quórum de instalación del Consejo Directivo con mínimo 3 de sus miembros.", funcionesAsociadas := ["quorumInstalacionConsejoArt28_3", "quorumValidoArt28_3"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Requisitos (10 años de experiencia) e inhabilidades de miembros del Consejo Directivo.", funcionesAsociadas := ["experienciaMinimaConsejoAniosArt29", "miembroConsejoElegibleArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Representación legal y titularidad de coactiva del Director General o delegado provincial.", funcionesAsociadas := ["ejercicioCoactivaYRepresentacionArt30"] }
  , { unidadId := "art-31", categoria := .definicion, resumen := "Definición de competencias y responsabilidades ejecutivas de la Dirección General.", funcionesAsociadas := ["AmbitoDireccionGeneralArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Atribuciones del Director General y actuación como secretario con voz y sin voto.", funcionesAsociadas := ["actuacionDirectorGeneralEnConsejoArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Inhabilidades del Director General, subrogación y autorización del Consejo para poderes.", funcionesAsociadas := ["poderEspecialDirectorGeneralValidoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Causales de destitución del Director General y prohibición de contratos 4to/2do grado.", funcionesAsociadas := ["maxGradoConsanguinidadContratoArt34", "maxGradoAfinidadContratoArt34", "incurreCausalDestitucionDGArt34"] }
  , { unidadId := "art-35", categoria := .definicion, resumen := "Misión principal de las Direcciones Provinciales en aseguramiento, recaudación y coactiva.", funcionesAsociadas := ["AmbitoDireccionProvincialArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Atribuciones operativas y presupuestarias del Director Provincial en su circunscripción.", funcionesAsociadas := ["actuacionDirectorProvincialEnCircunscripcionArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Requisitos del Director Provincial (5 años de experiencia reciente) e incompatibilidades.", funcionesAsociadas := ["experienciaRequeridaDirectorProvincialAniosArt37", "directorProvincialElegibleArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Deberes del Director Provincial y plazo hasta 30 de agosto para proforma provincial.", funcionesAsociadas := ["mesLimiteProformaProvincialArt38", "diaLimiteProformaProvincialArt38", "proformaProvincialEnPlazoArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Aplicación de las causales de destitución del Art. 34 al Director Provincial.", funcionesAsociadas := ["incurreCausalDestitucionDPArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Competencia de la Comisión Nacional de Apelaciones en derechos y obligaciones.", funcionesAsociadas := ["competenciaComisionNacionalApelacionesArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Término de 8 días para apelar, plazo de 90 días para resolver y silencio positivo.", funcionesAsociadas := ["EstadoApelacionArt41", "terminoApelacionDiasArt41", "plazoResolucionApelacionDiasArt41", "apelacionAdmisibleArt41", "estadoResolucionApelacionArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Integración de la Comisión Nacional de Apelaciones (3 abogados, 15 años experiencia).", funcionesAsociadas := ["miembrosComisionNacionalArt42", "experienciaMinimaComisionNacionalAniosArt42", "integracionComisionNacionalValidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Competencia en primera instancia de la Comisión Provincial de Prestaciones y Controversias.", funcionesAsociadas := ["competenciaComisionProvincialArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Integración de la Comisión Provincial (3 abogados, 10 años experiencia).", funcionesAsociadas := ["miembrosComisionProvincialArt44", "experienciaMinimaComisionProvincialAniosArt44", "integracionComisionProvincialValidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Dirección Actuarial subordinada al Consejo Directivo y Director de libre remoción.", funcionesAsociadas := ["directorActuarialValidoArt45"] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Separación estricta de fondos y reservas de cada seguro respecto del patrimonio del IESS.", funcionesAsociadas := ["usoFondosSeparadosPermitidoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Separación contable y presupuestaria entre fondos propios y fondos del seguro universal.", funcionesAsociadas := ["contabilidadSeparadaIESSValidaArt50"] }
  , { unidadId := "art-51", categoria := .definicion, resumen := "Definición de recursos administrados acreditados a fondos presupuestarios por remisión a Arts. 4-5.", funcionesAsociadas := ["RecursoAdministradoIESSArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Fondos propios del IESS y límite del 3 % de recaudaciones para gastos administrativos.", funcionesAsociadas := ["topeGastosAdministrativosBpsArt52", "gastoAdministrativoEnTopeArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Vigencia anual del Presupuesto Consolidado y liquidación hasta el 31 de marzo siguiente.", funcionesAsociadas := ["mesLimiteLiquidacionPresupuestoArt53", "diaLimiteLiquidacionPresupuestoArt53", "liquidacionPresupuestoEnPlazoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Equilibrio presupuestario: egresos corrientes estimados no pueden superar ingresos estimados.", funcionesAsociadas := ["proformaEquilibradaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Elaboración de proforma en septiembre, remisión al Ministerio de Finanzas y aprobación.", funcionesAsociadas := ["mesElaboracionProformaArt55", "elaboracionProformaValidaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Etapas y requisitos de compromiso y pago en la ejecución presupuestaria.", funcionesAsociadas := ["ejecucionGastoValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Control presupuestario previo, concurrente y auditorías operacionales posteriores.", funcionesAsociadas := ["controlPresupuestarioCompletoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil y penal en la ejecución presupuestaria.", funcionesAsociadas := ["sujetoResponsabilidadPresupuestariaArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Definición del Fondo Presupuestario Anual de cada Administradora de Seguros.", funcionesAsociadas := ["ConceptoFondoPresupuestarioArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Distribución de competencias de formulación, aprobación y control del Fondo Presupuestario.", funcionesAsociadas := ["competenciaPresupuestariaAdministradoraArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Inversiones no privativas y prohibición al Banco Central de inmovilizar depósitos del IESS.", funcionesAsociadas := ["inmovilizacionDepositosIESSPorBCEPermitidaArt61"] }
  , { unidadId := "art-62", categoria := .definicion, resumen := "Catálogo de inversiones privativas del IESS.", funcionesAsociadas := ["InversionPrivativaIESSArt62"] }
  , { unidadId := "art-62-innum-1", categoria := .regla_determinista, resumen := "Créditos hipotecarios (tasa actuarial, 25/15 años, mora patronal 30 días, vencimiento 3 cuotas).", funcionesAsociadas := ["TipoPrestamoHipotecarioArt62_1", "plazoMaxHipotecarioAdquisicionAniosArt62_1", "plazoMaxHipotecarioRemodelacionAniosArt62_1", "plazoMoraPatronalHipotecarioDiasArt62_1", "cuotasVencimientoAnticipadoHipotecarioArt62_1", "prestamoHipotecarioValidoArt62_1", "vencimientoAnticipadoHipotecarioArt62_1"] }
  , { unidadId := "art-62-innum-2", categoria := .regla_determinista, resumen := "Exención tributaria de préstamos hipotecarios salvo impuestos seccionales autónomos.", funcionesAsociadas := ["exentoImpuestoHipotecarioIESSArt62_2"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Créditos quirografarios (36 imposiciones, tope 60 SBU, plazo 5 años, cero comisiones).", funcionesAsociadas := ["minImposicionesQuirografarioMesesArt63", "maxMontoQuirografarioSBUArt63", "plazoMaxQuirografarioAniosArt63", "prestamoQuirografarioValidoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Adquisición y conservación de bienes raíces según reglamento y derecho común.", funcionesAsociadas := ["adquisicionBienRaizIESSValidaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Prohibición de venta directa de inmuebles; obligatoriedad de subasta pública.", funcionesAsociadas := ["enajenacionInmuebleIESSValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Lineamientos de inversión de reservas técnicas e informes trimestrales (3 meses).", funcionesAsociadas := ["periodicidadInformeInversionesMesesArt66", "informeInversionesEnPlazoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Representación societaria por Director General o Subdirector y cese automático.", funcionesAsociadas := ["representacionJuntaIESSValidaArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Servicio del Monte de Piedad sujeto a informes técnicos de factibilidad y rentabilidad.", funcionesAsociadas := ["aperturaMontePiedadValidaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Descuento de títulos hipotecarios sujeto a certificación de no poseer vivienda propia.", funcionesAsociadas := ["descuentoTituloHipotecarioValidoArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Inembargabilidad y patrimonio familiar de inmuebles financiados salvo crédito o permiso IESS.", funcionesAsociadas := ["embargoOGravamenInmuebleIESSPermitidoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Prohibición de préstamos al Gobierno Central, gobiernos seccionales y terceros.", funcionesAsociadas := ["prestamoPermitidoPorDestinoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Recaudación global y acreditación proporcional a cada Fondo Presupuestario.", funcionesAsociadas := ["acreditacionRecaudacionGlobalArt72"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Retención automática del BCE y plazo de 15 días para transferir aportes públicos.", funcionesAsociadas := ["plazoTransferenciaAportesPublicosDiasArt74", "transferenciaAportesPublicosEnPlazoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Obligación patronal privada y responsabilidad solidaria de mandatarios y representantes.", funcionesAsociadas := ["responsabilidadSolidariaPatronalArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Suspensión de cesantía y fondos de reserva por glosas hasta absolución o pago.", funcionesAsociadas := ["cesantiaYFondoReservaHabilitadosConGlosaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Prohibición de cancelar cauciones fiscales sin informe previo del Director Provincial.", funcionesAsociadas := ["cancelacionCaucionPorCGEValidaArt77"] }
  , { unidadId := "art-78", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Nulidad de pagos directos de aportes al trabajador salvo excepción del Código del Trabajo.", funcionesAsociadas := ["pagoDirectoAportesTrabajadorValidoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Multa, reembolso, exigibilidad de préstamos y solidaridad por afiliación fraudulenta.", funcionesAsociadas := ["sancionAfiliacionFraudulentaAplicaArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Competencia de la Comisión Provincial para declarar afiliación fraudulenta.", funcionesAsociadas := ["competenciaDeclararFraudeAfiliacionArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Recaudación de créditos IESS y BIESS mediante retenciones obligatorias de sueldos.", funcionesAsociadas := ["retencionCreditosIESSBiessObligatoriaArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Límite de hasta 2 pagos posteriores para descontar aportes personales atrasados al trabajador.", funcionesAsociadas := ["maxPagosPosterioresDescuentoArt83", "patronoPuedeDescontarAporteAtrasadoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Recepción facultativa de planillas parciales en casos calificados por Dirección Provincial.", funcionesAsociadas := ["planillaParcialPermitidaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Entrega por bancos depositarios en 48 horas y recargo interbancario más 5 pp por mora.", funcionesAsociadas := ["terminoEntregaBancoDepositarioHorasArt85", "recargoIncumplimientoBancoBpsArt85", "entregaBancoEnTerminoArt85", "tasaMoraBancoBpsArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Retenciones en obras públicas y bloqueo de abonos y garantía sin certificado IESS.", funcionesAsociadas := ["abonoYDevolucionGarantiaObraPublicaPermitidaArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Certificado de cumplimiento con el IESS previo al pago de planillas y actos societarios.", funcionesAsociadas := ["tramitePlanillaOCompaniaPermitidoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Certificado patronal emitido en 15 días con vigencia máxima de 30 días.", funcionesAsociadas := ["plazoEmisionCertificadoNoMoraDiasArt88", "vigenciaMaxCertificadoNoMoraDiasArt88", "certificadoNoMoraValidoArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Interés por mora patronal igual al máximo convencional del BCE más 4 puntos.", funcionesAsociadas := ["incrementoMoraPatronalBpsArt89", "tasaInteresMoraPatronalBpsArt89"] }
  , { unidadId := "art-90", categoria := .regla_derrotable, resumen := "Bloqueo de fondos por CGE a entidades públicas morosas salvo convenio garantizado.", funcionesAsociadas := ["bloqueoFondosEntidadPublicaProcedeArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Convenios de purga de mora por fuerza mayor y ejecución coactiva desde 2 dividendos impagos.", funcionesAsociadas := ["dividendosImpagosCoactivaPurgaArt91", "convenioPurgaAdmisibleArt91", "procedeCoactivaPurgaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Autorización de convenios de purga por Consejo, Director General o Provincial según cuantía.", funcionesAsociadas := ["autorizacionConvenioPurgaValidaArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Garantías hipotecarias o financieras incondicionales, irrevocables y de pago inmediato.", funcionesAsociadas := ["garantiaConvenioPurgaValidaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Responsabilidad patronal tras 30 días de mora y regla de concesión inmediata al asegurado.", funcionesAsociadas := ["plazoGraciaMoraPatronalDiasArt94", "cobroResponsabilidadPatronalProcedeArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Inicio de coactiva en 30 días desde el hecho de responsabilidad patronal.", funcionesAsociadas := ["plazoInicioCoactivaDiasArt95", "coactivaEnPlazoYSuspendibleArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Obligación de otorgar salud, maternidad, desempleo y funerales aun en mora patronal.", funcionesAsociadas := ["prestacionObligatoriaAunEnMoraArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Solidaridad del sucesor empresarial y emisión de certificado de obligaciones en 30 días.", funcionesAsociadas := ["plazoCertificadoSucesorEmpresaDiasArt97", "certificadoSucesorEnPlazoArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Suspensión de matrícula por la Cámara ante mora patronal superior a 90 días.", funcionesAsociadas := ["umbralMoraSuspensionMatriculaDiasArt98", "procedeSuspensionMatriculaCamaraArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Análisis trimestral (3 meses) de mora patronal y castigo contable sin condonación.", funcionesAsociadas := ["periodicidadRevisionMoraMesesArt99", "castigoContableMoraValidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Prohibición absoluta de exonerar intereses, multas y recargos en convenios y liquidaciones.", funcionesAsociadas := ["liquidacionConvenioIncluyeRecargosValidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Remoción y responsabilidad civil/pecuniaria por actuaciones ilegales o votos contrarios.", funcionesAsociadas := ["responsabilidadPersonalFuncionarioIESSArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Beneficiarios del Seguro General de Salud incluyendo hijos y dependientes hasta 18 años.", funcionesAsociadas := ["edadLimiteDependienteSaludAniosArt102", "beneficiarioSeguroSaludArt102"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lss_b1_antinomia_quorum_art28_vs_art28_3 :
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 1 2 = true ∧
    quorumValidoArt28_3 2 = false := by
  decide

theorem thm_lss_b1_tope_exencion_materia_gravada_20_por_ciento_art14 :
    ∀ (retrib exenc : CentavosUSD),
      exenc.valor * 5 > retrib.valor →
      sumaExenciones1a5EnTopeArt14 retrib exenc = false := by
  intro retrib exenc h
  unfold sumaExenciones1a5EnTopeArt14 topeExencionMateriaGravadaBpsArt14
  cases Nat.eq_zero_or_pos retrib.valor with
  | inl hz => simp [hz]
  | inr hpos =>
    simp only [hpos, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    right
    omega

theorem thm_lss_b1_pension_mas_favorable_domina_ambas_art15_1 :
    ∀ (a b : CentavosUSD),
      (pensionMasFavorableArt15_1 a b).valor ≥ a.valor ∧
      (pensionMasFavorableArt15_1 a b).valor ≥ b.valor := by
  intro a b
  unfold pensionMasFavorableArt15_1
  exact ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

theorem thm_lss_b1_inmovilizacion_bce_prohibida_art61 :
    ∀ (inmov : Bool),
      inmov = true →
      inmovilizacionDepositosIESSPorBCEPermitidaArt61 true inmov = false := by
  intro inmov h
  subst h
  rfl

theorem thm_lss_b1_gastos_admin_max_3_por_ciento_art52 :
    ∀ (ing gasto : CentavosUSD),
      gasto.valor * 100 > ing.valor * 3 →
      gastoAdministrativoEnTopeArt52 ing gasto = false := by
  intro ing gasto h
  unfold gastoAdministrativoEnTopeArt52 topeGastosAdministrativosBpsArt52
  cases Nat.eq_zero_or_pos ing.valor with
  | inl hz => simp [hz]
  | inr hpos =>
    simp only [hpos, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    right
    omega

theorem thm_lss_b1_mora_patronal_supera_bce_en_400_bps_art89 :
    ∀ (bce : PuntosBase),
      (tasaInteresMoraPatronalBpsArt89 bce).valor = bce.valor + 400 := by
  intro bce
  rfl

theorem thm_lss_b1_prohibida_exoneracion_recargos_mora_art100 :
    liquidacionConvenioIncluyeRecargosValidaArt100 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    transparenciaAccesoIESSValidoArt1_1 ⟨29⟩ true true true false = true ∧
    transparenciaAccesoIESSValidoArt1_1 ⟨30⟩ true true true false = true ∧
    transparenciaAccesoIESSValidoArt1_1 ⟨31⟩ true true true false = false ∧
    contingenciaCubiertaArt3 false false .cesantia = true ∧
    contingenciaCubiertaArt3 true false .vejez = false ∧
    contingenciaCubiertaArt3 true true .vejez = true ∧
    esFuenteFinanciamientoSUOArt4 .aportacionIndividual = true ∧
    esFuenteFinanciamientoSSCArt5 .aporteDiferenciadoCampesino = true ∧
    nuevaPrestacionValidaArt6 true true true = true ∧
    nuevaPrestacionValidaArt6 true true false = false ∧
    proteccionDiscapacitadoNoAfiliadoValidaArt7 false true = true ∧
    proteccionDiscapacitadoNoAfiliadoValidaArt7 true true = false ∧
    contribucionOBeneficioPermitidoArt8 true true = true ∧
    contribucionOBeneficioPermitidoArt8 true false = false ∧
    devolucionAportesPermitidaArt8 true false false = true ∧
    devolucionAportesPermitidaArt8 true true false = false ∧
    coberturaContingenciaSujetoArt10 .beneficiarioOrfandad .enfermedad ⟨17⟩ = true ∧
    coberturaContingenciaSujetoArt10 .beneficiarioOrfandad .enfermedad ⟨18⟩ = true ∧
    coberturaContingenciaSujetoArt10 .beneficiarioOrfandad .enfermedad ⟨19⟩ = false ∧
    coberturaContingenciaSujetoArt10 .afiliadoVoluntarioSinDependencia .cesantia ⟨25⟩ = false ∧
    integraMateriaGravadaArt12 .determinacionObjetiva true false = true ∧
    integraMateriaGravadaArt12 .determinacionObjetiva true true = false ∧
    aplicaBasePresuntivaAportacionArt13 true true = true ∧
    aplicaBasePresuntivaAportacionArt13 false true = false := by
  decide

example :
    sumaExenciones1a5EnTopeArt14 ⟨10000⟩ ⟨1999⟩ = true ∧
    sumaExenciones1a5EnTopeArt14 ⟨10000⟩ ⟨2000⟩ = true ∧
    sumaExenciones1a5EnTopeArt14 ⟨10000⟩ ⟨2001⟩ = false ∧
    aporteCampesinoEnRangoArt15 ⟨199⟩ = false ∧
    aporteCampesinoEnRangoArt15 ⟨200⟩ = true ∧
    aporteCampesinoEnRangoArt15 ⟨250⟩ = true ∧
    aporteCampesinoEnRangoArt15 ⟨300⟩ = true ∧
    aporteCampesinoEnRangoArt15 ⟨301⟩ = false ∧
    pensionMasFavorableArt15_1 ⟨50000⟩ ⟨75000⟩ = ⟨75000⟩ ∧
    retencionPrestacionPermitidaArt16 true false = true ∧
    retencionPrestacionPermitidaArt16 false false = false ∧
    exoneracionImportacionIESSValidaArt16 true true = true ∧
    exoneracionImportacionIESSValidaArt16 true false = false ∧
    administracionAfiliacionYRecaudacionValidaArt19 true = true ∧
    administracionAfiliacionYRecaudacionValidaArt19 false = false ∧
    auditorInternoElegibleArt24 true false true ⟨5⟩ ⟨4⟩ = false ∧
    auditorInternoElegibleArt24 true false true ⟨6⟩ ⟨4⟩ = true ∧
    auditorInternoElegibleArt24 true false true ⟨6⟩ ⟨3⟩ = false ∧
    auditorInternoElegibleArt24 true false true ⟨6⟩ ⟨5⟩ = false ∧
    reglamentoInternoIESSValidoArt25 true = true ∧
    reglamentoInternoIESSValidoArt25 false = false ∧
    presupuestoAnualEnPlazoArt27 12 30 = true ∧
    presupuestoAnualEnPlazoArt27 12 31 = true ∧
    presupuestoAnualEnPlazoArt27 12 32 = false ∧
    presupuestoAnualEnPlazoArt27 13 1 = false ∧
    estadosSemestralesEnPlazoArt27 false 3 30 = true ∧
    estadosSemestralesEnPlazoArt27 false 3 31 = false ∧
    estadosSemestralesEnPlazoArt27 false 4 1 = false ∧
    estadosSemestralesEnPlazoArt27 true 9 30 = true ∧
    estadosSemestralesEnPlazoArt27 true 9 31 = false ∧
    estadosSemestralesEnPlazoArt27 true 10 1 = false ∧
    informeAnualEnPlazoArt27 7 31 = true ∧
    informeAnualEnPlazoArt27 7 32 = false ∧
    informeAnualEnPlazoArt27 8 1 = false := by
  decide

example :
    integracionYQuorumConsejoArt28 2 ⟨4⟩ 1 2 = false ∧
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 1 2 = true ∧
    integracionYQuorumConsejoArt28 4 ⟨4⟩ 1 2 = false ∧
    integracionYQuorumConsejoArt28 3 ⟨3⟩ 1 2 = false ∧
    integracionYQuorumConsejoArt28 3 ⟨5⟩ 1 2 = false ∧
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 0 2 = true ∧
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 1 3 = true ∧
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 2 2 = false ∧
    integracionYQuorumConsejoArt28 3 ⟨4⟩ 1 1 = false ∧
    ejercicioYRemocionConsejoValidoArt28_2 true false true true true = true ∧
    ejercicioYRemocionConsejoValidoArt28_2 true false true true false = false ∧
    quorumValidoArt28_3 2 = false ∧
    quorumValidoArt28_3 3 = true ∧
    quorumValidoArt28_3 4 = true ∧
    miembroConsejoElegibleArt29 true true ⟨9⟩ false false false false false = false ∧
    miembroConsejoElegibleArt29 true true ⟨10⟩ false false false false false = true ∧
    miembroConsejoElegibleArt29 true true ⟨11⟩ false false false false false = true ∧
    ejercicioCoactivaYRepresentacionArt30 true false = true ∧
    ejercicioCoactivaYRepresentacionArt30 false false = false ∧
    actuacionDirectorGeneralEnConsejoArt32 true true false = true ∧
    actuacionDirectorGeneralEnConsejoArt32 true true true = false ∧
    poderEspecialDirectorGeneralValidoArt33 false true = true ∧
    poderEspecialDirectorGeneralValidoArt33 false false = false ∧
    incurreCausalDestitucionDGArt34 false false false false false false 0 0 = false ∧
    incurreCausalDestitucionDGArt34 false false false false false false 1 0 = true ∧
    incurreCausalDestitucionDGArt34 false false false false false false 4 0 = true ∧
    incurreCausalDestitucionDGArt34 false false false false false false 5 0 = false ∧
    incurreCausalDestitucionDGArt34 false false false false false false 0 1 = true ∧
    incurreCausalDestitucionDGArt34 false false false false false false 0 2 = true ∧
    incurreCausalDestitucionDGArt34 false false false false false false 0 3 = false ∧
    actuacionDirectorProvincialEnCircunscripcionArt36 true = true ∧
    actuacionDirectorProvincialEnCircunscripcionArt36 false = false ∧
    directorProvincialElegibleArt37 true true false ⟨4⟩ = false ∧
    directorProvincialElegibleArt37 true true false ⟨5⟩ = true ∧
    directorProvincialElegibleArt37 true true false ⟨6⟩ = true := by
  decide

example :
    proformaProvincialEnPlazoArt38 8 29 = true ∧
    proformaProvincialEnPlazoArt38 8 30 = true ∧
    proformaProvincialEnPlazoArt38 8 31 = false ∧
    proformaProvincialEnPlazoArt38 9 1 = false ∧
    incurreCausalDestitucionDPArt39 false false false false false false 4 0 = true ∧
    competenciaComisionNacionalApelacionesArt40 true = true ∧
    competenciaComisionNacionalApelacionesArt40 false = false ∧
    apelacionAdmisibleArt41 false false ⟨7⟩ = true ∧
    apelacionAdmisibleArt41 false false ⟨8⟩ = true ∧
    apelacionAdmisibleArt41 false false ⟨9⟩ = false ∧
    estadoResolucionApelacionArt41 ⟨89⟩ false = .enTramite ∧
    estadoResolucionApelacionArt41 ⟨90⟩ false = .enTramite ∧
    estadoResolucionApelacionArt41 ⟨91⟩ false = .aceptadaPorSilencioPositivo ∧
    estadoResolucionApelacionArt41 ⟨90⟩ true = .resueltaEnPlazo ∧
    integracionComisionNacionalValidaArt42 2 ⟨15⟩ true true false = false ∧
    integracionComisionNacionalValidaArt42 3 ⟨14⟩ true true false = false ∧
    integracionComisionNacionalValidaArt42 3 ⟨15⟩ true true false = true ∧
    integracionComisionNacionalValidaArt42 3 ⟨16⟩ true true false = true ∧
    integracionComisionNacionalValidaArt42 4 ⟨15⟩ true true false = false ∧
    competenciaComisionProvincialArt43 true false = true ∧
    competenciaComisionProvincialArt43 false false = false ∧
    integracionComisionProvincialValidaArt44 2 ⟨10⟩ true true false = false ∧
    integracionComisionProvincialValidaArt44 3 ⟨9⟩ true true false = false ∧
    integracionComisionProvincialValidaArt44 3 ⟨10⟩ true true false = true ∧
    integracionComisionProvincialValidaArt44 3 ⟨11⟩ true true false = true ∧
    integracionComisionProvincialValidaArt44 4 ⟨10⟩ true true false = false ∧
    directorActuarialValidoArt45 true true = true ∧
    directorActuarialValidoArt45 true false = false := by
  decide

example :
    usoFondosSeparadosPermitidoArt49 true true = true ∧
    usoFondosSeparadosPermitidoArt49 false true = false ∧
    contabilidadSeparadaIESSValidaArt50 true = true ∧
    contabilidadSeparadaIESSValidaArt50 false = false ∧
    gastoAdministrativoEnTopeArt52 ⟨10000⟩ ⟨299⟩ = true ∧
    gastoAdministrativoEnTopeArt52 ⟨10000⟩ ⟨300⟩ = true ∧
    gastoAdministrativoEnTopeArt52 ⟨10000⟩ ⟨301⟩ = false ∧
    liquidacionPresupuestoEnPlazoArt53 2025 2026 3 30 = true ∧
    liquidacionPresupuestoEnPlazoArt53 2025 2026 3 31 = true ∧
    liquidacionPresupuestoEnPlazoArt53 2025 2026 3 32 = false ∧
    liquidacionPresupuestoEnPlazoArt53 2025 2026 4 1 = false ∧
    liquidacionPresupuestoEnPlazoArt53 2025 2027 3 31 = false ∧
    proformaEquilibradaArt54 ⟨1000⟩ ⟨1000⟩ = true ∧
    proformaEquilibradaArt54 ⟨1001⟩ ⟨1000⟩ = false ∧
    elaboracionProformaValidaArt55 8 true true = false ∧
    elaboracionProformaValidaArt55 9 true true = true ∧
    elaboracionProformaValidaArt55 10 true true = false ∧
    ejecucionGastoValidaArt56 true true true true = true ∧
    ejecucionGastoValidaArt56 true true false true = false ∧
    controlPresupuestarioCompletoArt57 true true true = true ∧
    controlPresupuestarioCompletoArt57 true false true = false ∧
    sujetoResponsabilidadPresupuestariaArt58 true = true ∧
    sujetoResponsabilidadPresupuestariaArt58 false = false ∧
    competenciaPresupuestariaAdministradoraArt60 true true true true = true ∧
    competenciaPresupuestariaAdministradoraArt60 false true true true = false ∧
    inmovilizacionDepositosIESSPorBCEPermitidaArt61 true false = true ∧
    inmovilizacionDepositosIESSPorBCEPermitidaArt61 true true = false := by
  decide

example :
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨24⟩ ⟨0⟩ false ⟨0⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨25⟩ ⟨0⟩ false ⟨0⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨26⟩ ⟨0⟩ false ⟨0⟩ false true = false ∧
    prestamoHipotecarioValidoArt62_1 .remodelacionAmpliacionMejoramiento ⟨800⟩ ⟨700⟩ ⟨14⟩ ⟨0⟩ false ⟨0⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .remodelacionAmpliacionMejoramiento ⟨800⟩ ⟨700⟩ ⟨15⟩ ⟨0⟩ false ⟨0⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .remodelacionAmpliacionMejoramiento ⟨800⟩ ⟨700⟩ ⟨16⟩ ⟨0⟩ false ⟨0⟩ false true = false ∧
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨20⟩ ⟨0⟩ true ⟨29⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨20⟩ ⟨0⟩ true ⟨30⟩ false true = true ∧
    prestamoHipotecarioValidoArt62_1 .adquisicionOConstruccionVivienda ⟨800⟩ ⟨700⟩ ⟨20⟩ ⟨0⟩ true ⟨31⟩ false true = false ∧
    vencimientoAnticipadoHipotecarioArt62_1 2 = false ∧
    vencimientoAnticipadoHipotecarioArt62_1 3 = true ∧
    vencimientoAnticipadoHipotecarioArt62_1 4 = true ∧
    exentoImpuestoHipotecarioIESSArt62_2 false = true ∧
    exentoImpuestoHipotecarioIESSArt62_2 true = false ∧
    prestamoQuirografarioValidoArt63 false ⟨35⟩ ⟨10⟩ ⟨3⟩ ⟨0⟩ = false ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨10⟩ ⟨3⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨37⟩ ⟨10⟩ ⟨3⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨59⟩ ⟨3⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨60⟩ ⟨3⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨61⟩ ⟨3⟩ ⟨0⟩ = false ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨10⟩ ⟨4⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨10⟩ ⟨5⟩ ⟨0⟩ = true ∧
    prestamoQuirografarioValidoArt63 false ⟨36⟩ ⟨10⟩ ⟨6⟩ ⟨0⟩ = false ∧
    adquisicionBienRaizIESSValidaArt64 true true = true ∧
    adquisicionBienRaizIESSValidaArt64 true false = false ∧
    enajenacionInmuebleIESSValidaArt65 true = true ∧
    enajenacionInmuebleIESSValidaArt65 false = false ∧
    informeInversionesEnPlazoArt66 ⟨2⟩ = true ∧
    informeInversionesEnPlazoArt66 ⟨3⟩ = true ∧
    informeInversionesEnPlazoArt66 ⟨4⟩ = false ∧
    representacionJuntaIESSValidaArt67 true true false = true ∧
    representacionJuntaIESSValidaArt67 false true false = false ∧
    aperturaMontePiedadValidaArt68 true true = true ∧
    aperturaMontePiedadValidaArt68 true false = false ∧
    descuentoTituloHipotecarioValidoArt69 true true = true ∧
    descuentoTituloHipotecarioValidoArt69 false true = false ∧
    embargoOGravamenInmuebleIESSPermitidoArt70 false false = false ∧
    embargoOGravamenInmuebleIESSPermitidoArt70 true false = true ∧
    prestamoPermitidoPorDestinoArt71 true = true ∧
    prestamoPermitidoPorDestinoArt71 false = false ∧
    acreditacionRecaudacionGlobalArt72 true = true ∧
    acreditacionRecaudacionGlobalArt72 false = false := by
  decide

example :
    transferenciaAportesPublicosEnPlazoArt74 ⟨14⟩ true = true ∧
    transferenciaAportesPublicosEnPlazoArt74 ⟨15⟩ true = true ∧
    transferenciaAportesPublicosEnPlazoArt74 ⟨16⟩ true = false ∧
    responsabilidadSolidariaPatronalArt75 true = true ∧
    responsabilidadSolidariaPatronalArt75 false = false ∧
    cesantiaYFondoReservaHabilitadosConGlosaArt76 true false false = false ∧
    cesantiaYFondoReservaHabilitadosConGlosaArt76 true true false = true ∧
    cancelacionCaucionPorCGEValidaArt77 true true = true ∧
    cancelacionCaucionPorCGEValidaArt77 false true = false ∧
    pagoDirectoAportesTrabajadorValidoArt79 true = true ∧
    pagoDirectoAportesTrabajadorValidoArt79 false = false ∧
    sancionAfiliacionFraudulentaAplicaArt80 true = true ∧
    sancionAfiliacionFraudulentaAplicaArt80 false = false ∧
    competenciaDeclararFraudeAfiliacionArt81 true = true ∧
    competenciaDeclararFraudeAfiliacionArt81 false = false ∧
    retencionCreditosIESSBiessObligatoriaArt82 true = true ∧
    retencionCreditosIESSBiessObligatoriaArt82 false = false ∧
    patronoPuedeDescontarAporteAtrasadoArt83 1 = true ∧
    patronoPuedeDescontarAporteAtrasadoArt83 2 = true ∧
    patronoPuedeDescontarAporteAtrasadoArt83 3 = false ∧
    planillaParcialPermitidaArt84 true true = true ∧
    planillaParcialPermitidaArt84 true false = false ∧
    entregaBancoEnTerminoArt85 ⟨47⟩ = true ∧
    entregaBancoEnTerminoArt85 ⟨48⟩ = true ∧
    entregaBancoEnTerminoArt85 ⟨49⟩ = false ∧
    tasaMoraBancoBpsArt85 ⟨300⟩ = ⟨800⟩ ∧
    abonoYDevolucionGarantiaObraPublicaPermitidaArt86 true true = true ∧
    abonoYDevolucionGarantiaObraPublicaPermitidaArt86 false true = false ∧
    tramitePlanillaOCompaniaPermitidoArt87 true = true ∧
    tramitePlanillaOCompaniaPermitidoArt87 false = false ∧
    certificadoNoMoraValidoArt88 ⟨14⟩ ⟨30⟩ false = true ∧
    certificadoNoMoraValidoArt88 ⟨15⟩ ⟨30⟩ false = true ∧
    certificadoNoMoraValidoArt88 ⟨16⟩ ⟨30⟩ false = false ∧
    certificadoNoMoraValidoArt88 ⟨15⟩ ⟨29⟩ false = true ∧
    certificadoNoMoraValidoArt88 ⟨15⟩ ⟨31⟩ false = false ∧
    tasaInteresMoraPatronalBpsArt89 ⟨1000⟩ = ⟨1400⟩ ∧
    bloqueoFondosEntidadPublicaProcedeArt90 true false = true ∧
    bloqueoFondosEntidadPublicaProcedeArt90 true true = false := by
  decide

example :
    convenioPurgaAdmisibleArt91 true false = true ∧
    convenioPurgaAdmisibleArt91 true true = false ∧
    procedeCoactivaPurgaArt91 1 = false ∧
    procedeCoactivaPurgaArt91 2 = true ∧
    procedeCoactivaPurgaArt91 3 = true ∧
    autorizacionConvenioPurgaValidaArt92 true = true ∧
    autorizacionConvenioPurgaValidaArt92 false = false ∧
    garantiaConvenioPurgaValidaArt93 true false true ⟨1000⟩ ⟨1000⟩ = true ∧
    garantiaConvenioPurgaValidaArt93 true false true ⟨999⟩ ⟨1000⟩ = false ∧
    cobroResponsabilidadPatronalProcedeArt94 ⟨29⟩ = false ∧
    cobroResponsabilidadPatronalProcedeArt94 ⟨30⟩ = false ∧
    cobroResponsabilidadPatronalProcedeArt94 ⟨31⟩ = true ∧
    coactivaEnPlazoYSuspendibleArt95 ⟨29⟩ false false = true ∧
    coactivaEnPlazoYSuspendibleArt95 ⟨30⟩ false false = true ∧
    coactivaEnPlazoYSuspendibleArt95 ⟨31⟩ false false = false ∧
    prestacionObligatoriaAunEnMoraArt96 true = true ∧
    prestacionObligatoriaAunEnMoraArt96 false = false ∧
    certificadoSucesorEnPlazoArt97 ⟨29⟩ true = true ∧
    certificadoSucesorEnPlazoArt97 ⟨30⟩ true = true ∧
    certificadoSucesorEnPlazoArt97 ⟨31⟩ true = false ∧
    procedeSuspensionMatriculaCamaraArt98 ⟨89⟩ true = false ∧
    procedeSuspensionMatriculaCamaraArt98 ⟨90⟩ true = false ∧
    procedeSuspensionMatriculaCamaraArt98 ⟨91⟩ true = true ∧
    castigoContableMoraValidoArt99 ⟨2⟩ true false = true ∧
    castigoContableMoraValidoArt99 ⟨3⟩ true false = true ∧
    castigoContableMoraValidoArt99 ⟨4⟩ true false = false ∧
    liquidacionConvenioIncluyeRecargosValidaArt100 false = true ∧
    responsabilidadPersonalFuncionarioIESSArt101 true false = true ∧
    responsabilidadPersonalFuncionarioIESSArt101 false false = false ∧
    beneficiarioSeguroSaludArt102 false false true ⟨17⟩ = true ∧
    beneficiarioSeguroSaludArt102 false false true ⟨18⟩ = true ∧
    beneficiarioSeguroSaludArt102 false false true ⟨19⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque01
