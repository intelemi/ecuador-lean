import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque02

Formalización granular integral de las 114 unidades del Bloque02 del
**Código Orgánico Integral Penal (COIP)**
(`codigo-organico-integral-penal`, `art-104` a `art-211`):
- Libro Primero, Título IV, Cap. I, Secciones II–IV (Arts. 104–139):
  comercialización de pornografía NNA, trabajos forzados (umbral 15 años),
  matrimonio servil, adopción ilegal, mendicidad, responsabilidad PJ (extinción y
  10–1000 SBU), disposiciones comunes de protección, definiciones y delitos del
  Derecho Internacional Humanitario contra personas y bienes protegidos (Arts. 111–139).
- Libro Primero, Título IV, Cap. II (Arts. 140–211):
  - Delitos contra la vida e integridad personal: asesinato (26–30 años), femicidio
    y femicidio agravado (22–26 años), sicariato, homicidio culposo y mala práctica
    profesional, aborto, tortura (< 18 / > 65 años), lesiones por días de incapacidad
    (4–8d, 9–30d, 31–90d, >90d, permanentes), abandono, intimidación, instigación al
    suicidio, hostigamiento y violencia intrafamiliar (Arts. 140–159).
  - Delitos contra la libertad personal, reproductiva e integridad sexual: privación
    ilegal, secuestro, secuestro extorsivo (> 8 días), desaparición involuntaria,
    desplazamiento y confinamiento forzado (≥ 2 habitantes), matrimonio forzado,
    inseminación y esterilización no consentida, acoso/ciberacoso sexual, estupro
    (> 18 con > 14 y < 18), abuso sexual (< 6 / < 14 años), violación incestuosa,
    exhibición y contacto/oferta sexual telemática (Arts. 160–174).
  - Delitos contra igualdad, intimidad, domicilio, honor y expresión (Arts. 176–184).
  - Delitos contra el derecho a la propiedad y propiedad intelectual: extorsión, estafa
    (> 2 víctimas o ≥ 50 SBU), abuso de confianza, servicios públicos, robo (4 escalas
    y SBU), fraude informático y equipos terminales móviles, hurto, abigeato, usurpación,
    tráfico de tierras, receptación, daño a bien ajeno, insolvencia/quiebra, propiedad
    intelectual y derechos de autor (> 50 SBU, 8–300 SBU, traslado 5 días, conciliación
    > 30 SBU), contravenciones de hurto (≤ 50 % SBU) y abigeato (≤ 1 SBU), y alteración
    de identidad (Arts. 185–211).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111"
  , "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119"
  , "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127"
  , "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135"
  , "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143"
  , "art-145", "art-146", "art-147", "art-148", "art-149", "art-151", "art-152", "art-153"
  , "art-154", "art-154-1", "art-154-2", "art-155", "art-156", "art-157", "art-158", "art-159"
  , "art-160", "art-161", "art-162", "art-163", "art-163-1", "art-163-2", "art-163-3", "art-163-2-innum-1"
  , "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171-1"
  , "art-172", "art-172-1", "art-173", "art-174", "art-176", "art-177", "art-178", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-205", "art-206", "art-207", "art-208", "art-208-a", "art-208-b", "art-208-c", "art-209"
  , "art-210", "art-211"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure RangoPenaAnios where
  minima : Anios
  maxima : Anios
  deriving DecidableEq, Repr, BEq

structure RangoPenaMeses where
  minima : Meses
  maxima : Meses
  deriving DecidableEq, Repr, BEq

structure RangoPenaDias where
  minima : Dias
  maxima : Dias
  deriving DecidableEq, Repr, BEq

structure RangoPenaHoras where
  minima : Horas
  maxima : Horas
  deriving DecidableEq, Repr, BEq

structure RangoMultaSBU where
  minima : SBU
  maxima : SBU
  deriving DecidableEq, Repr, BEq

inductive PersonaProtegidaDIHArt111 where
  | poblacionCivil
  | fueraDeCombateOCivilesEnPoderAdverso
  | personalSanitarioOReligioso
  | periodistaOCorresponsalGuerra
  | depusoArmas
  | apatridiaPreviaHostilidades
  | asiladoPoliticoORefugiado
  | personalONUOCruzRoja
  | otraPersonaConveniosGinebra1949
  deriving DecidableEq, Repr, BEq

inductive BienProtegidoDIHArt112 where
  | caracterCivilNoObjetivoMilitar
  | supervivenciaCivilYZonasSeguridad
  | misionPazOAsistenciaHumanitaria
  | buenVivirCultoArtesCienciaBeneficencia
  | patrimonioHistoricoCulturalOAmbiental
  | edificiosEducacionYHospitales
  | transporteSanitario
  | instalacionesFuerzasPeligrosas
  deriving DecidableEq, Repr, BEq

inductive ModalidadTorturaArt151 where
  | base
  | agravadaTecnicoOServidorPublicoOIdentidadOVulnerable
  | omisionServidorPublicoCompetente
  deriving DecidableEq, Repr, BEq

inductive ModalidadContravencionFamiliarArt159 where
  | lesionHastaTresDias
  | agresionFisicaSinLesion
  | sustraccionDestruccionBienes
  | improperiosDeshonra
  deriving DecidableEq, Repr, BEq

inductive ResultadoContravencionFamiliarArt159 where
  | prisionDias (rango : RangoPenaDias)
  | prisionOTtrabajoComunitario (dias : RangoPenaDias) (horas : RangoPenaHoras)
  | trabajoComunitario (horas : RangoPenaHoras)
  deriving DecidableEq, Repr, BEq

inductive NivelExtorsionArt185 where
  | base
  | agravadaVulnerabilidadOVinculoOAutoridad
  | agravadaPeriodicaAmenazaGraveCPLGDO
  deriving DecidableEq, Repr, BEq

inductive ModalidadEstafaArt186 where
  | base
  | tarjetaCajeroValoresOCompaniaFicticia
  | masDeDosPersonasOCincuentaSBUOSistemaFinanciero
  | sobreventaAforoEspectaculo
  deriving DecidableEq, Repr, BEq

inductive ResultadoEstafaArt186 where
  | anios (r : RangoPenaAnios)
  | dias (r : RangoPenaDias)
  deriving DecidableEq, Repr, BEq

inductive NivelRoboArt189 where
  | fuerzaEnLasCosas
  | violenciaPersonasOArmasOSustancias
  | lesionesPermanentesOBienesPublicosNoBelicos
  | materialBelicoSustanciasServidoresOGDO
  | muerteVictima
  deriving DecidableEq, Repr, BEq

inductive ModalidadDanoBienAjenoArt204 where
  | base
  | bienPublicoOServicioOCulturalOFuegoMueblesOReunionMasiva
  | venenoCorrosivoToxicoOViviendaHabitable
  | explosivosEnInmuebles
  deriving DecidableEq, Repr, BEq

inductive ModalidadAbigeatoArt199 where
  | simpleOAlteracionMarcas
  | conFuerza
  | conViolencia
  | conMuerte
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

/-- Art. 104: comercialización de pornografía de niños, niñas y adolescentes (`10–13` años). -/
def penaComercializacionPornografiaNNAArt104 : RangoPenaAnios :=
  { minima := ⟨10⟩, maxima := ⟨13⟩ }

def evaluarPornografiaComercialArt104 (conductaComercialOPosesion : Bool) : Option RangoPenaAnios :=
  if conductaComercialOPosesion then some penaComercializacionPornografiaNNAArt104 else none

/-- Art. 105: trabajos forzados u otras formas de explotación laboral (`10–13` años; umbral `15` años para adolescentes). -/
def edadUmbralTrabajoNNAAniosArt105 : Anios := ⟨15⟩

def configuraTrabajoForzadoPorEdadArt105 (edadTrabajador : Anios) (trabajoPeligrosoONocivo : Bool) : Bool :=
  decide (edadTrabajador.valor < edadUmbralTrabajoNNAAniosArt105.valor) || trabajoPeligrosoONocivo

def penaTrabajoForzadoArt105 (esTrabajoForzado : Bool) : Option RangoPenaAnios :=
  if esTrabajoForzado then some { minima := ⟨10⟩, maxima := ⟨13⟩ } else none

/-- Art. 106: promesa de matrimonio o unión de hecho servil (`10–13` años). -/
def penaMatrimonioServilArt106 (contraprestacionSinOposicion : Bool) : Option RangoPenaAnios :=
  if contraprestacionSinOposicion then some { minima := ⟨10⟩, maxima := ⟨13⟩ } else none

/-- Art. 107: adopción ilegal (`10–13` años). -/
def penaAdopcionIlegalArt107 (eludeProcedimientoLegal : Bool) : Option RangoPenaAnios :=
  if eludeProcedimientoLegal then some { minima := ⟨10⟩, maxima := ⟨13⟩ } else none

/-- Art. 108: empleo de personas para mendicidad (`10–13` años). -/
def penaMendicidadArt108 (someteAMendicidad : Bool) : Option RangoPenaAnios :=
  if someteAMendicidad then some { minima := ⟨10⟩, maxima := ⟨13⟩ } else none

/-- Art. 109: sanción a persona jurídica en Sección II/III: extinción y multa de `10` a `1000` SBU. -/
def multaPJExplotacionArt109 : RangoMultaSBU :=
  { minima := ⟨10⟩, maxima := ⟨1000⟩ }

def sancionPJExplotacionArt109 (pjResponsable : Bool) : Option (RangoMultaSBU × Bool) :=
  if pjResponsable then some (multaPJExplotacionArt109, true) else none

/-- Art. 110: disposiciones comunes Secciones II y III (suspensión cautelar hasta `4to`/`2do` grado, veto atenuante art. 45.2 y consentimiento irrelevante). -/
def gradoConsanguinidadCautelarArt110 : Nat := 4
def gradoAfinidadCautelarArt110 : Nat := 2

def suspenderCuidadoCautelarArt110
    (gradoConsanguinidad gradoAfinidad : Nat) (conyugeTutorOCustodio : Bool) : Bool :=
  conyugeTutorOCustodio ||
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadCautelarArt110) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadCautelarArt110)

def consentimientoOAtenuanteTemorAplicaArt110 (_consentimientoOTemor : Bool) : Bool :=
  false

/-- Art. 111–112: personas y bienes protegidos del DIH. -/
def esPersonaProtegidaDIHArt111 (_p : PersonaProtegidaDIHArt111) : Bool := true
def esBienProtegidoDIHArt112 (_b : BienProtegidoDIHArt112) : Bool := true

/-- Art. 114: aplicación de normas de conflicto armado independientemente de declaratoria formal o estado de excepción. -/
def aplicaNormasConflictoArmadoArt114 (conflictoTieneLugar hostilidadesCesaron : Bool) : Bool :=
  conflictoTieneLugar && !hostilidadesCesaron

/-- Art. 115: homicidio de persona protegida (`22–26` años). -/
def penaHomicidioPersonaProtegidaArt115 (enConflictoArmado : Bool) : Option RangoPenaAnios :=
  if enConflictoArmado then some { minima := ⟨22⟩, maxima := ⟨26⟩ } else none

/-- Art. 116: atentado a integridad sexual y reproductiva de persona protegida (pena aumentada en `1/3`). -/
def penaSexualPersonaProtegidaArt116 (penaBaseMeses : Meses) : Meses :=
  ⟨penaBaseMeses.valor + penaBaseMeses.valor / 3⟩

/-- Art. 117: lesiones a persona protegida (pena máxima de lesiones aumentada en `1/2`). -/
def penaLesionesPersonaProtegidaArt117 (penaMaximaLesionesMeses : Meses) : Meses :=
  ⟨penaMaximaLesionesMeses.valor + penaMaximaLesionesMeses.valor / 2⟩

/-- Art. 118–123: delitos DIH de `13` a `16` años. -/
def penaMutilacionExperimentosDIHArt118 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }
def penaTorturaDIHArt119 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }
def penaCastigosColectivosDIHArt120 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }
def penaMetodosProhibidosDIHArt121 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }
def penaArmasProhibidasDIHArt122 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }
def penaAtaqueBienesProtegidosDIHArt123 : RangoPenaAnios := { minima := ⟨13⟩, maxima := ⟨16⟩ }

def evaluarPenaDIH13A16Art118A123 (art : Nat) : Option RangoPenaAnios :=
  match art with
  | 118 => some penaMutilacionExperimentosDIHArt118
  | 119 => some penaTorturaDIHArt119
  | 120 => some penaCastigosColectivosDIHArt120
  | 121 => some penaMetodosProhibidosDIHArt121
  | 122 => some penaArmasProhibidasDIHArt122
  | 123 => some penaAtaqueBienesProtegidosDIHArt123
  | _ => none

/-- Art. 124–129: delitos DIH de `10–13` años y reclutamiento de NNA (`22–26` años). -/
def penaObstaculizacionSanitariaDIHArt124 : RangoPenaAnios := { minima := ⟨10⟩, maxima := ⟨13⟩ }
def penaPrivacionLibertadDIHArt125 : RangoPenaAnios := { minima := ⟨10⟩, maxima := ⟨13⟩ }
def penaAtaqueTerroristaDIHArt126 : RangoPenaAnios := { minima := ⟨10⟩, maxima := ⟨13⟩ }
def penaReclutamientoNNAArt127 : RangoPenaAnios := { minima := ⟨22⟩, maxima := ⟨26⟩ }
def penaTomaRehenesDIHArt128 : RangoPenaAnios := { minima := ⟨10⟩, maxima := ⟨13⟩ }
def penaInfraccionesParticipantesDIHArt129 : RangoPenaAnios := { minima := ⟨10⟩, maxima := ⟨13⟩ }

def evaluarPenaDIH124A129 (art : Nat) : Option RangoPenaAnios :=
  match art with
  | 124 => some penaObstaculizacionSanitariaDIHArt124
  | 125 => some penaPrivacionLibertadDIHArt125
  | 126 => some penaAtaqueTerroristaDIHArt126
  | 127 => some penaReclutamientoNNAArt127
  | 128 => some penaTomaRehenesDIHArt128
  | 129 => some penaInfraccionesParticipantesDIHArt129
  | _ => none

/-- Art. 130–139: otros delitos DIH (`7–10`, `5–7`, `3–5` y `1–3` años). -/
def penaTrasladoOcupanteDIHArt130 (objetoProtegerDerechos : Bool) : Option RangoPenaAnios :=
  if objetoProtegerDerechos then none else some { minima := ⟨7⟩, maxima := ⟨10⟩ }

def penaAbolicionDerechosDIHArt131 : RangoPenaAnios := { minima := ⟨7⟩, maxima := ⟨10⟩ }
def penaModificacionAmbientalDIHArt132 : RangoPenaAnios := { minima := ⟨7⟩, maxima := ⟨10⟩ }
def penaDenegacionGarantiasDIHArt133 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }
def penaOmisionSocorroDIHArt134 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }
def penaOmisionProteccionDIHArt135 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }
def penaContribucionesArbitrariasDIHArt136 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }
def penaProlongacionHostilidadesDIHArt137 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }

def penaDestruccionBienesDIHArt138 (necesidadMilitarImperativa : Bool) : Option RangoPenaAnios :=
  if necesidadMilitarImperativa then none else some { minima := ⟨3⟩, maxima := ⟨5⟩ }

def penaAbusoEmblemasDIHArt139 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }

def evaluarPenaDIH131A139 (art : Nat) (excepcion : Bool) : Option RangoPenaAnios :=
  match art with
  | 131 => some penaAbolicionDerechosDIHArt131
  | 132 => some penaModificacionAmbientalDIHArt132
  | 133 => some penaDenegacionGarantiasDIHArt133
  | 134 => some penaOmisionSocorroDIHArt134
  | 135 => some penaOmisionProteccionDIHArt135
  | 136 => some penaContribucionesArbitrariasDIHArt136
  | 137 => some penaProlongacionHostilidadesDIHArt137
  | 138 => penaDestruccionBienesDIHArt138 excepcion
  | 139 => some penaAbusoEmblemasDIHArt139
  | _ => none

/-- Art. 140: asesinato (`26–30` años). -/
def penaAsesinatoArt140 (concurreCircunstancia : Bool) : Option RangoPenaAnios :=
  if concurreCircunstancia then some { minima := ⟨26⟩, maxima := ⟨30⟩ } else none

/-- Art. 141–142: femicidio (`22–26` años) y agravantes al máximo (`26` años). -/
def penaFemicidioArt141 : RangoPenaAnios := { minima := ⟨22⟩, maxima := ⟨26⟩ }

def penaFemicidioAgravadoArt142 (concurreAgravante : Bool) : RangoPenaAnios :=
  if concurreAgravante then { minima := penaFemicidioArt141.maxima, maxima := penaFemicidioArt141.maxima }
  else penaFemicidioArt141

/-- Art. 143: sicariato (`26–30` años) y sola publicidad u oferta (`7–10` años). -/
def penaSicariatoArt143 (soloPublicidadUOferta : Bool) : RangoPenaAnios :=
  if soloPublicidadUOferta then { minima := ⟨7⟩, maxima := ⟨10⟩ }
  else { minima := ⟨26⟩, maxima := ⟨30⟩ }

/-- Art. 145: homicidio culposo (`3–5` años). -/
def penaHomicidioCulposoArt145 : RangoPenaAnios := { minima := ⟨3⟩, maxima := ⟨5⟩ }

def evaluarHomicidioCulposoArt145 (infringeDeberCuidado : Bool) : Option RangoPenaAnios :=
  if infringeDeberCuidado then some penaHomicidioCulposoArt145 else none

/-- Art. 146: homicidio culposo por mala práctica profesional (`1–3` años; acciones innecesarias/peligrosas/ilegítimas `3–5` años). -/
def penaHomicidioMalaPracticaArt146 (accionesInnecesariasPeligrosasIlegitimas : Bool) : RangoPenaAnios :=
  if accionesInnecesariasPeligrosasIlegitimas then { minima := ⟨3⟩, maxima := ⟨5⟩ }
  else { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 147: aborto con muerte (`7–10` años si consintió; `13–16` años si no consintió). -/
def penaAbortoConMuerteArt147 (mujerConsintio : Bool) : RangoPenaAnios :=
  if mujerConsintio then { minima := ⟨7⟩, maxima := ⟨10⟩ }
  else { minima := ⟨13⟩, maxima := ⟨16⟩ }

/-- Art. 148: aborto no consentido (`5–7` años). -/
def penaAbortoNoConsentidoArt148 (sinConsentimiento : Bool) : Option RangoPenaAnios :=
  if sinConsentimiento then some { minima := ⟨5⟩, maxima := ⟨7⟩ } else none

/-- Art. 149: aborto consentido (`12–36` meses tercero; `6–24` meses la mujer). -/
def penaAbortoConsentidoMesesArt149 (esLaMujer : Bool) : RangoPenaMeses :=
  if esLaMujer then { minima := ⟨6⟩, maxima := ⟨24⟩ }
  else { minima := ⟨12⟩, maxima := ⟨36⟩ }

/-- Art. 151: tortura (`7–10` años; agravada `< 18` o `> 65` años / servidor público / técnico / género `10–13` años; omisión `5–7` años). -/
def umbralMenorTorturaAniosArt151 : Anios := ⟨18⟩
def umbralAdultoMayorTorturaAniosArt151 : Anios := ⟨65⟩

def penaTorturaArt151
    (m : ModalidadTorturaArt151) (edadVictima : Anios) : RangoPenaAnios :=
  let agravaPorEdad :=
    decide (edadVictima.valor < umbralMenorTorturaAniosArt151.valor) ||
    decide (edadVictima.valor > umbralAdultoMayorTorturaAniosArt151.valor)
  match m with
  | .omisionServidorPublicoCompetente => { minima := ⟨5⟩, maxima := ⟨7⟩ }
  | .agravadaTecnicoOServidorPublicoOIdentidadOVulnerable => { minima := ⟨10⟩, maxima := ⟨13⟩ }
  | .base => if agravaPorEdad then { minima := ⟨10⟩, maxima := ⟨13⟩ } else { minima := ⟨7⟩, maxima := ⟨10⟩ }

/-- Art. 152: lesiones en días (5 tramos exactos, agravante concentración masiva `+1/3` máximo, culposa `1/4` mínimo y exención terapéutica). -/
def diasMinLesionesArt152 : Dias := ⟨4⟩
def diasMaxTramo1Art152 : Dias := ⟨8⟩
def diasMaxTramo2Art152 : Dias := ⟨30⟩
def diasMaxTramo3Art152 : Dias := ⟨90⟩

def rangoBaseLesionesDiasArt152
    (diasIncapacidad : Dias) (esPermanenteOEnajenacionOPerdidaOrgano : Bool) : Option RangoPenaDias :=
  if esPermanenteOEnajenacionOPerdidaOrgano then
    some { minima := ⟨1825⟩, maxima := ⟨2555⟩ }  -- 5 a 7 años (en días base 365)
  else if diasIncapacidad.valor < diasMinLesionesArt152.valor then
    none
  else if diasIncapacidad.valor ≤ diasMaxTramo1Art152.valor then
    some { minima := ⟨30⟩, maxima := ⟨60⟩ }
  else if diasIncapacidad.valor ≤ diasMaxTramo2Art152.valor then
    some { minima := ⟨60⟩, maxima := ⟨365⟩ }   -- 2 meses a 1 año
  else if diasIncapacidad.valor ≤ diasMaxTramo3Art152.valor then
    some { minima := ⟨365⟩, maxima := ⟨1095⟩ } -- 1 a 3 años
  else
    some { minima := ⟨1095⟩, maxima := ⟨1825⟩ } -- 3 a 5 años

def rangoBaseLesionesMesesArt152
    (diasIncapacidad : Dias) (esPermanenteOEnajenacionOPerdidaOrgano : Bool) : Option RangoPenaMeses :=
  if esPermanenteOEnajenacionOPerdidaOrgano then
    some { minima := ⟨60⟩, maxima := ⟨84⟩ }
  else if diasIncapacidad.valor < diasMinLesionesArt152.valor then
    none
  else if diasIncapacidad.valor ≤ diasMaxTramo1Art152.valor then
    some { minima := ⟨1⟩, maxima := ⟨2⟩ }
  else if diasIncapacidad.valor ≤ diasMaxTramo2Art152.valor then
    some { minima := ⟨2⟩, maxima := ⟨12⟩ }
  else if diasIncapacidad.valor ≤ diasMaxTramo3Art152.valor then
    some { minima := ⟨12⟩, maxima := ⟨36⟩ }
  else
    some { minima := ⟨36⟩, maxima := ⟨60⟩ }

def penaLesionesEvaluadaArt152
    (diasIncapacidad : Dias) (esPermanente esConcentracionMasiva esCulposa accionTerapeuticaLicita : Bool) : Option RangoPenaDias :=
  if accionTerapeuticaLicita then none
  else
    match rangoBaseLesionesDiasArt152 diasIncapacidad esPermanente with
    | none => none
    | some r =>
      if esCulposa then
        let q := r.minima.valor / 4
        some { minima := ⟨q⟩, maxima := ⟨q⟩ }
      else if esConcentracionMasiva then
        let ag := r.maxima.valor + r.maxima.valor / 3
        some { minima := ⟨ag⟩, maxima := ⟨ag⟩ }
      else
        some r

/-- Art. 153: abandono de persona (`1–3` años; lesiones `art-152` + `1/3`; muerte `16–19` años). -/
def penaAbandonoPersonaMesesArt153
    (produjoMuerte produjoLesiones : Bool) (diasLesion : Dias) (lesionPermanente : Bool) : RangoPenaMeses :=
  if produjoMuerte then { minima := ⟨192⟩, maxima := ⟨228⟩ }
  else if produjoLesiones then
    match rangoBaseLesionesMesesArt152 diasLesion lesionPermanente with
    | none => { minima := ⟨12⟩, maxima := ⟨36⟩ }
    | some r => { minima := ⟨r.minima.valor + r.minima.valor / 3⟩, maxima := ⟨r.maxima.valor + r.maxima.valor / 3⟩ }
  else { minima := ⟨12⟩, maxima := ⟨36⟩ }

/-- Art. 154: intimidación (`1–3` años; contra servidor público para acto contrario a ley `3–5` años). -/
def penaIntimidacionArt154 (contraServidorPublicoActoContrario : Bool) : RangoPenaAnios :=
  if contraServidorPublicoActoContrario then { minima := ⟨3⟩, maxima := ⟨5⟩ }
  else { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 154.1: instigación al suicidio (`1–3` años). -/
def penaInstigacionSuicidioArt154_1 (influenciaDeterminante : Bool) : Option RangoPenaAnios :=
  if influenciaDeterminante then some { minima := ⟨1⟩, maxima := ⟨3⟩ } else none

/-- Art. 154.2: hostigamiento (`6–12` meses; `< 18` o discapacidad `12–36` meses; máximo si autolesiones). -/
def edadMenorHostigamientoAniosArt154_2 : Anios := ⟨18⟩

def penaHostigamientoMesesArt154_2
    (edadVictima : Anios) (discapacidadOIncapacidad derivoAutolesiones : Bool) : RangoPenaMeses :=
  let agravada := decide (edadVictima.valor < edadMenorHostigamientoAniosArt154_2.valor) || discapacidadOIncapacidad
  let base := if agravada then { minima := ⟨12⟩, maxima := ⟨36⟩ } else { minima := ⟨6⟩, maxima := ⟨12⟩ }
  if derivoAutolesiones then { minima := base.maxima, maxima := base.maxima } else base

/-- Art. 155: definición de miembro del núcleo familiar (hasta `2do` grado de afinidad y vínculos afectivos/convivencia). -/
def gradoAfinidadNucleoFamiliarArt155 : Nat := 2

def esMiembroNucleoFamiliarArt155 (gradoAfinidad : Nat) (vinculoConyugalFamiliarOIntimo : Bool) : Bool :=
  vinculoConyugalFamiliarOIntimo || (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadNucleoFamiliarArt155)

/-- Art. 156: violencia física contra mujer o miembros del núcleo familiar (lesiones art. 152 aumentadas en `1/3`). -/
def penaViolenciaFisicaFamiliarMesesArt156 (diasLesion : Dias) (permanente : Bool) : Option RangoPenaMeses :=
  match rangoBaseLesionesMesesArt152 diasLesion permanente with
  | none => none
  | some r => some { minima := ⟨r.minima.valor + r.minima.valor / 3⟩, maxima := ⟨r.maxima.valor + r.maxima.valor / 3⟩ }

/-- Art. 157: violencia psicológica (`6–12` meses; grupo atención prioritaria/trastorno mental `12–36` meses). -/
def penaViolenciaPsicologicaMesesArt157 (atencionPrioritariaOTrastorno : Bool) : RangoPenaMeses :=
  if atencionPrioritariaOTrastorno then { minima := ⟨12⟩, maxima := ⟨36⟩ }
  else { minima := ⟨6⟩, maxima := ⟨12⟩ }

/-- Art. 158: violencia sexual contra mujer o núcleo familiar (máximo de pena cuando víctima es NNA, adulto mayor o discapacidad). -/
def aplicaMaximoViolenciaSexualFamiliarArt158 (esNNAOAdultoMayorODiscapacidad : Bool) : Bool :=
  esNNAOAdultoMayorODiscapacidad

/-- Art. 159: contravenciones de violencia contra mujer o miembros del núcleo familiar (`≤ 3` días `15–30`d; `5–10`d o `60–120`h; `40–80`h; `50–100`h). -/
def limiteDiasContravencionViolenciaArt159 : Dias := ⟨3⟩

def sancionContravencionViolenciaFamiliarArt159
    (m : ModalidadContravencionFamiliarArt159) (diasDano : Dias) : Option ResultadoContravencionFamiliarArt159 :=
  match m with
  | .lesionHastaTresDias =>
    if decide (diasDano.valor ≤ limiteDiasContravencionViolenciaArt159.valor) then
      some (.prisionDias { minima := ⟨15⟩, maxima := ⟨30⟩ })
    else none
  | .agresionFisicaSinLesion =>
    some (.prisionOTtrabajoComunitario { minima := ⟨5⟩, maxima := ⟨10⟩ } { minima := ⟨60⟩, maxima := ⟨120⟩ })
  | .sustraccionDestruccionBienes =>
    some (.trabajoComunitario { minima := ⟨40⟩, maxima := ⟨80⟩ })
  | .improperiosDeshonra =>
    some (.trabajoComunitario { minima := ⟨50⟩, maxima := ⟨100⟩ })

/-- Art. 160: privación ilegal de libertad por servidor público (`1–3` años; lugar no destinado `3–5` años). -/
def penaPrivacionIlegalServidorArt160 (lugarNoDestinado : Bool) : RangoPenaAnios :=
  if lugarNoDestinado then { minima := ⟨3⟩, maxima := ⟨5⟩ } else { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 161: secuestro (`5–7` años). -/
def penaSecuestroArt161 : RangoPenaAnios := { minima := ⟨5⟩, maxima := ⟨7⟩ }

def evaluarSecuestroArt161 (enContraVoluntad : Bool) : Option RangoPenaAnios :=
  if enContraVoluntad then some penaSecuestroArt161 else none

/-- Art. 162: secuestro extorsivo (`13–16` años; agravantes incl. `> 8` días, `< 18` o `> 65` años -> máximo + `1/3` = `256` meses; muerte `26–30` años). -/
def diasAgravanteSecuestroArt162 : Dias := ⟨8⟩
def edadMenorSecuestroAniosArt162 : Anios := ⟨18⟩
def edadMayorSecuestroAniosArt162 : Anios := ⟨65⟩
def gradoConsanguinidadSecuestroArt162 : Nat := 4
def gradoAfinidadSecuestroArt162 : Nat := 2

def penaSecuestroExtorsivoMesesArt162
    (produjoMuerte : Bool) (diasPrivacion : Dias) (edadVictima : Anios)
    (gradoConsanguinidad gradoAfinidad : Nat) (otraAgravante : Bool) : RangoPenaMeses :=
  if produjoMuerte then { minima := ⟨312⟩, maxima := ⟨360⟩ }
  else
    let agrava :=
      otraAgravante ||
      decide (diasPrivacion.valor > diasAgravanteSecuestroArt162.valor) ||
      decide (edadVictima.valor < edadMenorSecuestroAniosArt162.valor) ||
      decide (edadVictima.valor > edadMayorSecuestroAniosArt162.valor) ||
      (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadSecuestroArt162) ||
      (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadSecuestroArt162)
    if agrava then { minima := ⟨256⟩, maxima := ⟨256⟩ } -- 16 años (192m) + 1/3 (64m)
    else { minima := ⟨156⟩, maxima := ⟨192⟩ }

/-- Art. 163: simulación de secuestro (`6` meses a `2` años). -/
def penaSimulacionSecuestroMesesArt163 : RangoPenaMeses := { minima := ⟨6⟩, maxima := ⟨24⟩ }

def evaluarSimulacionSecuestroArt163 (simulaSecuestro : Bool) : Option RangoPenaMeses :=
  if simulaSecuestro then some penaSimulacionSecuestroMesesArt163 else none

/-- Art. 163.1: desaparición involuntaria (`7–10` años; `> 8` días o `< 18`/`> 65` -> `10–13` años; muerte `22–26` años). -/
def diasAgravanteDesaparicionArt163_1 : Dias := ⟨8⟩
def edadMenorDesaparicionAniosArt163_1 : Anios := ⟨18⟩
def edadMayorDesaparicionAniosArt163_1 : Anios := ⟨65⟩

def penaDesaparicionInvoluntariaArt163_1
    (produjoMuerte : Bool) (diasPrivacion : Dias) (edadVictima : Anios) (otraAgravante : Bool) : RangoPenaAnios :=
  if produjoMuerte then { minima := ⟨22⟩, maxima := ⟨26⟩ }
  else if otraAgravante ||
      decide (diasPrivacion.valor > diasAgravanteDesaparicionArt163_1.valor) ||
      decide (edadVictima.valor < edadMenorDesaparicionAniosArt163_1.valor) ||
      decide (edadVictima.valor > edadMayorDesaparicionAniosArt163_1.valor) then
    { minima := ⟨10⟩, maxima := ⟨13⟩ }
  else { minima := ⟨7⟩, maxima := ⟨10⟩ }

/-- Art. 163.2: desplazamiento forzado interno por GDO (`7–10` años). -/
def penaDesplazamientoForzadoArt163_2 (actividadGDO : Bool) : Option RangoPenaAnios :=
  if actividadGDO then some { minima := ⟨7⟩, maxima := ⟨10⟩ } else none

/-- Art. 163.3: confinamiento forzado por GDO (`≥ 2` habitantes afectados -> `5–7` años). -/
def minimoHabitantesConfinamientoArt163_3 : Nat := 2

def penaConfinamientoForzadoArt163_3 (actividadGDO : Bool) (numHabitantesRestringidos : Nat) : Option RangoPenaAnios :=
  if actividadGDO && numHabitantesRestringidos ≥ minimoHabitantesConfinamientoArt163_3 then
    some { minima := ⟨5⟩, maxima := ⟨7⟩ }
  else none

/-- Art. 163.2.innum.1: matrimonio o unión de hecho forzada (`3–5` años; `< 18` o incapacidad o núcleo familiar/poder `5–7` años). -/
def edadMenorMatrimonioForzadoAniosArt163_2i1 : Anios := ⟨18⟩

def penaMatrimonioForzadoArt163_2_innum1
    (edadVictima : Anios) (incapacidadONucleoOPoder : Bool) : RangoPenaAnios :=
  if decide (edadVictima.valor < edadMenorMatrimonioForzadoAniosArt163_2i1.valor) || incapacidadONucleoOPoder then
    { minima := ⟨5⟩, maxima := ⟨7⟩ }
  else { minima := ⟨3⟩, maxima := ⟨5⟩ }

/-- Art. 164: inseminación no consentida (`5–7` años; `< 18` años o incapacidad `7–10` años). -/
def edadMenorInseminacionAniosArt164 : Anios := ⟨18⟩

def penaInseminacionNoConsentidaArt164 (edadVictima : Anios) (incapacidadComprenderOResistir : Bool) : RangoPenaAnios :=
  if decide (edadVictima.valor < edadMenorInseminacionAniosArt164.valor) || incapacidadComprenderOResistir then
    { minima := ⟨7⟩, maxima := ⟨10⟩ }
  else { minima := ⟨5⟩, maxima := ⟨7⟩ }

/-- Art. 165: privación forzada de capacidad de reproducción (`7–10` años; `< 18` años o incapacidad `10–13` años). -/
def edadMenorEsterilizacionAniosArt165 : Anios := ⟨18⟩

def penaPrivacionReproduccionArt165
    (justificacionClinicaConConsentimiento : Bool) (edadVictima : Anios) (incapacidad : Bool) : Option RangoPenaAnios :=
  if justificacionClinicaConConsentimiento then none
  else if decide (edadVictima.valor < edadMenorEsterilizacionAniosArt165.valor) || incapacidad then
    some { minima := ⟨10⟩, maxima := ⟨13⟩ }
  else some { minima := ⟨7⟩, maxima := ⟨10⟩ }

/-- Art. 166: acoso y ciberacoso sexual (`1–5` años; `< 18`/discapacidad `3–5` años; máximo por núcleo/autolesión; `+1/3` si daño o servidor público). -/
def edadMenorAcosoAniosArt166 : Anios := ⟨18⟩

def penaAcosoSexualMesesArt166
    (edadVictima : Anios) (discapacidadOIncapacidad nucleoFamiliarOAutolesion danoPersonalOSeguridadServidor : Bool) : RangoPenaMeses :=
  let esAgravadaEdad := decide (edadVictima.valor < edadMenorAcosoAniosArt166.valor) || discapacidadOIncapacidad
  let base := if esAgravadaEdad then { minima := ⟨36⟩, maxima := ⟨60⟩ } else { minima := ⟨12⟩, maxima := ⟨60⟩ }
  let fijada := if nucleoFamiliarOAutolesion then { minima := base.maxima, maxima := base.maxima } else base
  if danoPersonalOSeguridadServidor then
    { minima := ⟨fijada.minima.valor + fijada.minima.valor / 3⟩
    , maxima := ⟨fijada.maxima.valor + fijada.maxima.valor / 3⟩ }
  else fijada

/-- Art. 167: estupro (autor `> 18` años con víctima `> 14` y `< 18` años mediante engaño -> `1–3` años). -/
def edadAutorEstuproAniosArt167 : Anios := ⟨18⟩
def edadMinVictimaEstuproAniosArt167 : Anios := ⟨14⟩
def edadMaxVictimaEstuproAniosArt167 : Anios := ⟨18⟩

def configuraEstuproArt167 (edadAutor edadVictima : Anios) (medianteEngano : Bool) : Bool :=
  medianteEngano &&
  decide (edadAutor.valor > edadAutorEstuproAniosArt167.valor) &&
  decide (edadVictima.valor > edadMinVictimaEstuproAniosArt167.valor) &&
  decide (edadVictima.valor < edadMaxVictimaEstuproAniosArt167.valor)

def penaEstuproArt167 (edadAutor edadVictima : Anios) (medianteEngano : Bool) : Option RangoPenaAnios :=
  if configuraEstuproArt167 edadAutor edadVictima medianteEngano then
    some { minima := ⟨1⟩, maxima := ⟨3⟩ }
  else none

/-- Art. 168: distribución de material pornográfico a NNA (`1–3` años). -/
def penaDistribucionPornografiaNNAArt168 (entregaMaterialPornografico : Bool) : Option RangoPenaAnios :=
  if entregaMaterialPornografico then some { minima := ⟨1⟩, maxima := ⟨3⟩ } else none

/-- Art. 169: corrupción de NNA (exposición nociva `1–3` años; ingreso a prostíbulos/pornografía `3–5` años). -/
def penaCorrupcionNNAArt169 (ingresoProstibuloOPornografia : Bool) : RangoPenaAnios :=
  if ingresoProstibuloOPornografia then { minima := ⟨3⟩, maxima := ⟨5⟩ }
  else { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 170: abuso sexual (`3–5` años; `< 14`/discapacidad/lesión permanente `7–10` años; `< 6` años `10–13` años; máximo si grabado/transmitido). -/
def edadMenor6AbusoAniosArt170 : Anios := ⟨6⟩
def edadMenor14AbusoAniosArt170 : Anios := ⟨14⟩

def penaAbusoSexualArt170
    (edadVictima : Anios) (discapacidadOLesionPermanente grabadoOTransmitidoEnVivo : Bool) : RangoPenaAnios :=
  let base :=
    if decide (edadVictima.valor < edadMenor6AbusoAniosArt170.valor) then { minima := ⟨10⟩, maxima := ⟨13⟩ }
    else if decide (edadVictima.valor < edadMenor14AbusoAniosArt170.valor) || discapacidadOLesionPermanente then
      { minima := ⟨7⟩, maxima := ⟨10⟩ }
    else { minima := ⟨3⟩, maxima := ⟨5⟩ }
  if grabadoOTransmitidoEnVivo then { minima := base.maxima, maxima := base.maxima } else base

/-- Art. 171.1: violación incestuosa (hasta `4to` consanguinidad o `2do` afinidad -> máximo del Art. 171; con muerte `22–26` años). -/
def gradoConsanguinidadIncestoArt171_1 : Nat := 4
def gradoAfinidadIncestoArt171_1 : Nat := 2

def configuraViolacionIncestuosaArt171_1
    (ascendienteODescendiente : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  ascendienteODescendiente ||
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadIncestoArt171_1) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadIncestoArt171_1)

def penaViolacionIncestuosaArt171_1 (produjoMuerte : Bool) : Option RangoPenaAnios :=
  if produjoMuerte then some { minima := ⟨22⟩, maxima := ⟨26⟩ } else none

/-- Art. 172: utilización de personas (`< 18`, `> 65` o discapacidad) para exhibición corporal sexual (`7–10` años). -/
def edadMenorExhibicionAniosArt172 : Anios := ⟨18⟩
def edadMayorExhibicionAniosArt172 : Anios := ⟨65⟩

def penaExhibicionPersonasVulnerablesArt172 (edadVictima : Anios) (tieneDiscapacidad : Bool) : Option RangoPenaAnios :=
  if decide (edadVictima.valor < edadMenorExhibicionAniosArt172.valor) ||
     decide (edadVictima.valor > edadMayorExhibicionAniosArt172.valor) ||
     tieneDiscapacidad then
    some { minima := ⟨7⟩, maxima := ⟨10⟩ }
  else none

/-- Art. 172.1: extorsión sexual (`3–5` años). -/
def penaExtorsionSexualArt172_1 : RangoPenaAnios := { minima := ⟨3⟩, maxima := ⟨5⟩ }

def evaluarExtorsionSexualArt172_1 (violenciaAmenazaOChantaje : Bool) : Option RangoPenaAnios :=
  if violenciaAmenazaOChantaje then some penaExtorsionSexualArt172_1 else none

/-- Art. 173: contacto con finalidad sexual con menores de `18` años por medios electrónicos (`1–3` años; coacción o suplantación `3–5` años). -/
def edadMenorContactoElectronicoAniosArt173 : Anios := ⟨18⟩

def penaContactoSexualElectronicoArt173
    (edadVictima : Anios) (discapacidadConSuplantacion coaccionOIntimidacionOSuplantacion : Bool) : Option RangoPenaAnios :=
  let aplicaVictima := decide (edadVictima.valor < edadMenorContactoElectronicoAniosArt173.valor) || discapacidadConSuplantacion
  if !aplicaVictima then none
  else if coaccionOIntimidacionOSuplantacion then some { minima := ⟨3⟩, maxima := ⟨5⟩ }
  else some { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 174: oferta de servicios sexuales con menores de `18` años por medios electrónicos (`7–10` años). -/
def edadMenorOfertaSexualAniosArt174 : Anios := ⟨18⟩

def penaOfertaSexualMenoresArt174 (edadVictima : Anios) : Option RangoPenaAnios :=
  if decide (edadVictima.valor < edadMenorOfertaSexualAniosArt174.valor) then
    some { minima := ⟨7⟩, maxima := ⟨10⟩ }
  else none

/-- Art. 176: discriminación (`1–3` años; servidor público `3–5` años; excepción acción afirmativa). -/
def penaDiscriminacionArt176 (esPoliticaAccionAfirmativa esServidorPublico : Bool) : Option RangoPenaAnios :=
  if esPoliticaAccionAfirmativa then none
  else if esServidorPublico then some { minima := ⟨3⟩, maxima := ⟨5⟩ }
  else some { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 177: actos de odio (`1–3` años; heridas -> lesiones `art-152` + `1/3`; muerte `22–26` años). -/
def penaActosDeOdioMesesArt177
    (produjoMuerte produjoHeridas : Bool) (diasLesion : Dias) (lesionPermanente : Bool) : RangoPenaMeses :=
  if produjoMuerte then { minima := ⟨264⟩, maxima := ⟨312⟩ }
  else if produjoHeridas then
    match rangoBaseLesionesMesesArt152 diasLesion lesionPermanente with
    | none => { minima := ⟨12⟩, maxima := ⟨36⟩ }
    | some r => { minima := ⟨r.minima.valor + r.minima.valor / 3⟩, maxima := ⟨r.maxima.valor + r.maxima.valor / 3⟩ }
  else { minima := ⟨12⟩, maxima := ⟨36⟩ }

/-- Art. 178: violación a la intimidad (`1–3` años; exento si interviene personalmente o es información pública). -/
def penaViolacionIntimidadArt178 (intervienePersonalmente esInformacionPublica : Bool) : Option RangoPenaAnios :=
  if intervienePersonalmente || esInformacionPublica then none
  else some { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 180: difusión de información de circulación restringida (`1–3` años). -/
def penaDifusionInfoRestringidaArt180 (esInformacionRestringida : Bool) : Option RangoPenaAnios :=
  if esInformacionRestringida then some { minima := ⟨1⟩, maxima := ⟨3⟩ } else none

/-- Art. 181: violación de propiedad privada (`6–12` meses; violencia/intimidación `12–36` meses; servidor público sin autorización `36–60` meses). -/
def penaViolacionDomicilioMesesArt181 (servidorPublicoSinAutorizacion conViolenciaOIntimidacion : Bool) : RangoPenaMeses :=
  if servidorPublicoSinAutorizacion then { minima := ⟨36⟩, maxima := ⟨60⟩ }
  else if conViolenciaOIntimidacion then { minima := ⟨12⟩, maxima := ⟨36⟩ }
  else { minima := ⟨6⟩, maxima := ⟨12⟩ }

/-- Art. 182: calumnia (`6–24` meses; exenciones por defensa judicial, prueba veracidad o retractación previa a sentencia ejecutoriada). -/
def penaCalumniaMesesArt182
    (enDefensaDeCausa proboVeracidadSinSobreseimiento retractacionOportunaPublicada : Bool) : Option RangoPenaMeses :=
  if enDefensaDeCausa || proboVeracidadSinSobreseimiento || retractacionOportunaPublicada then none
  else some { minima := ⟨6⟩, maxima := ⟨24⟩ }

/-- Art. 183–184: restricción a libertad de expresión y de culto (`6–24` meses). -/
def penaRestriccionExpresionArt183 : RangoPenaMeses := { minima := ⟨6⟩, maxima := ⟨24⟩ }
def penaRestriccionCultoArt184 : RangoPenaMeses := { minima := ⟨6⟩, maxima := ⟨24⟩ }

def evaluarRestriccionExpresionOCultoArt183A184 (esCulto conViolencia : Bool) : Option RangoPenaMeses :=
  if !conViolencia then none
  else if esCulto then some penaRestriccionCultoArt184
  else some penaRestriccionExpresionArt183

/-- Art. 185: extorsión (`3–5` años + `20–24` SBU; agravada `5–7` años + `24–40` SBU incl. `< 18` o `> 65` o `4to`/`2do` grado; agravada máxima `7–10` años + `40–80` SBU). -/
def edadMenorExtorsionAniosArt185 : Anios := ⟨18⟩
def edadMayorExtorsionAniosArt185 : Anios := ⟨65⟩
def gradoConsanguinidadExtorsionArt185 : Nat := 4
def gradoAfinidadExtorsionArt185 : Nat := 2

def clasificarNivelExtorsionArt185
    (edadVictima : Anios) (gradoConsanguinidad gradoAfinidad : Nat) (nivel2PeriodicaOCPLOGDO : Bool) : NivelExtorsionArt185 :=
  if nivel2PeriodicaOCPLOGDO then .agravadaPeriodicaAmenazaGraveCPLGDO
  else if decide (edadVictima.valor < edadMenorExtorsionAniosArt185.valor) ||
      decide (edadVictima.valor > edadMayorExtorsionAniosArt185.valor) ||
      (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadExtorsionArt185) ||
      (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadExtorsionArt185) then
    .agravadaVulnerabilidadOVinculoOAutoridad
  else .base

def penaExtorsionArt185 : NivelExtorsionArt185 → RangoPenaAnios × RangoMultaSBU
  | .base => ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, { minima := ⟨20⟩, maxima := ⟨24⟩ })
  | .agravadaVulnerabilidadOVinculoOAutoridad => ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, { minima := ⟨24⟩, maxima := ⟨40⟩ })
  | .agravadaPeriodicaAmenazaGraveCPLGDO => ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, { minima := ⟨40⟩, maxima := ⟨80⟩ })

/-- Art. 186: estafa (`5–7` años; máximo `7` años en fraudes específicos; `> 2` personas o `≥ 50` SBU `7–10` años; sobreventa aforo `30–90` días; PJ `100–200` SBU). -/
def umbralPerjudicadosEstafaArt186 : Nat := 2
def umbralPerjuicioSBUEstafaArt186 : SBU := ⟨50⟩
def multaPJEstafaArt186 : RangoMultaSBU := { minima := ⟨100⟩, maxima := ⟨200⟩ }

def clasificarEstafaArt186
    (numPerjudicados : Nat) (perjuicioSBU : SBU) (sistemaFinanciero sobreventaAforo fraudeTarjetaOCajero : Bool) : ModalidadEstafaArt186 :=
  if sobreventaAforo then .sobreventaAforoEspectaculo
  else if numPerjudicados > umbralPerjudicadosEstafaArt186 ||
          decide (perjuicioSBU.cantidad ≥ umbralPerjuicioSBUEstafaArt186.cantidad) ||
          sistemaFinanciero then
    .masDeDosPersonasOCincuentaSBUOSistemaFinanciero
  else if fraudeTarjetaOCajero then .tarjetaCajeroValoresOCompaniaFicticia
  else .base

def penaEstafaArt186 (m : ModalidadEstafaArt186) (pjResponsable : Bool) : ResultadoEstafaArt186 × Option RangoMultaSBU :=
  let pena := match m with
    | .base => .anios { minima := ⟨5⟩, maxima := ⟨7⟩ }
    | .tarjetaCajeroValoresOCompaniaFicticia => .anios { minima := ⟨7⟩, maxima := ⟨7⟩ }
    | .masDeDosPersonasOCincuentaSBUOSistemaFinanciero => .anios { minima := ⟨7⟩, maxima := ⟨10⟩ }
    | .sobreventaAforoEspectaculo => .dias { minima := ⟨30⟩, maxima := ⟨90⟩ }
  (pena, if pjResponsable then some multaPJEstafaArt186 else none)

/-- Art. 187: abuso de confianza (`1–3` años). -/
def penaAbusoConfianzaArt187 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }

def evaluarAbusoConfianzaArt187 (disposicionIndebida : Bool) : Option RangoPenaAnios :=
  if disposicionIndebida then some penaAbusoConfianzaArt187 else none

/-- Art. 188: aprovechamiento ilícito de servicios públicos (`6–24` meses; máximo servidor; prestación ilegal `12–36` meses). -/
def penaServiciosPublicosIlicitosMesesArt188
    (prestacionIlegalSinAutorizacion esServidorPublicoQueFacilita : Bool) : RangoPenaMeses :=
  if prestacionIlegalSinAutorizacion then { minima := ⟨12⟩, maxima := ⟨36⟩ }
  else if esServidorPublicoQueFacilita then { minima := ⟨24⟩, maxima := ⟨24⟩ }
  else { minima := ⟨6⟩, maxima := ⟨24⟩ }

/-- Art. 189: robo en 4 niveles con SBU y muerte (`22–26` años). -/
def penaRoboArt189 : NivelRoboArt189 → RangoPenaAnios × Option RangoMultaSBU
  | .fuerzaEnLasCosas => ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, some { minima := ⟨10⟩, maxima := ⟨20⟩ })
  | .violenciaPersonasOArmasOSustancias => ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, some { minima := ⟨20⟩, maxima := ⟨40⟩ })
  | .lesionesPermanentesOBienesPublicosNoBelicos => ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, some { minima := ⟨40⟩, maxima := ⟨80⟩ })
  | .materialBelicoSustanciasServidoresOGDO => ({ minima := ⟨10⟩, maxima := ⟨13⟩ }, some { minima := ⟨80⟩, maxima := ⟨120⟩ })
  | .muerteVictima => ({ minima := ⟨22⟩, maxima := ⟨26⟩ }, none)

/-- Art. 190–194: fraude electrónico y delitos con terminales móviles (`1–3` años). -/
def penaFraudeElectronicoArt190 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }
def penaReprogramacionMovilesArt191 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }
def penaComercializacionBasesIMEIArt192 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }
def penaReemplazoEtiquetasMovilesArt193 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }
def penaComercializacionMovilesArt194 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }

def evaluarDelitosElectronicosYMovilesArt190A194 (art : Nat) : Option RangoPenaAnios :=
  match art with
  | 190 => some penaFraudeElectronicoArt190
  | 191 => some penaReprogramacionMovilesArt191
  | 192 => some penaComercializacionBasesIMEIArt192
  | 193 => some penaReemplazoEtiquetasMovilesArt193
  | 194 => some penaComercializacionMovilesArt194
  | _ => none

/-- Art. 195: posesión de infraestructura para alterar terminales móviles (`1–3` años; exento si es solo apertura de bandas). -/
def penaPosesionInfraestructuraMovilesArt195 (soloAperturaDeBandas : Bool) : Option RangoPenaAnios :=
  if soloAperturaDeBandas then none else some { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 196: hurto (`6–24` meses; sobre bienes públicos máximo aumentado en `1/3` = `32` meses). -/
def penaHurtoMesesArt196 (sobreBienesPublicos : Bool) : RangoPenaMeses :=
  if sobreBienesPublicos then { minima := ⟨32⟩, maxima := ⟨32⟩ }
  else { minima := ⟨6⟩, maxima := ⟨24⟩ }

/-- Art. 197: hurto de bienes policiales o militares (`3–5` años material bélico; `1–3` años medicinas/vestuario/víveres). -/
def penaHurtoPolicialMilitarArt197 (esMaterialBelico : Bool) : RangoPenaAnios :=
  if esMaterialBelico then { minima := ⟨3⟩, maxima := ⟨5⟩ } else { minima := ⟨1⟩, maxima := ⟨3⟩ }

/-- Art. 198: apropiación de bienes requisados por servidor policial o militar (impone el máximo de la pena del delito). -/
def penaApropiacionRequisicionArt198 (rangoBase : RangoPenaAnios) : RangoPenaAnios :=
  { minima := rangoBase.maxima, maxima := rangoBase.maxima }

/-- Art. 199: abigeato (`1–3`, `3–5`, `5–7` y `22–26` años más comiso). -/
def penaAbigeatoArt199 (m : ModalidadAbigeatoArt199) : RangoPenaAnios × Bool :=
  let r := match m with
    | .simpleOAlteracionMarcas => { minima := ⟨1⟩, maxima := ⟨3⟩ }
    | .conFuerza => { minima := ⟨3⟩, maxima := ⟨5⟩ }
    | .conViolencia => { minima := ⟨5⟩, maxima := ⟨7⟩ }
    | .conMuerte => { minima := ⟨22⟩, maxima := ⟨26⟩ }
  (r, true)

/-- Art. 200: usurpación (`6–24` meses; con intimidación o violencia `12–36` meses). -/
def penaUsurpacionMesesArt200 (conViolenciaOIntimidacion : Bool) : RangoPenaMeses :=
  if conViolenciaOIntimidacion then { minima := ⟨12⟩, maxima := ⟨36⟩ }
  else { minima := ⟨6⟩, maxima := ⟨24⟩ }

/-- Art. 201: ocupación ilegal o tráfico de tierras (`5–7` años; máximo por loteo sin permiso; PJ extinción + `100–200` SBU). -/
def multaPJTraficoTierrasArt201 : RangoMultaSBU := { minima := ⟨100⟩, maxima := ⟨200⟩ }

def penaTraficoTierrasArt201 (ventaLotesSinPermiso pjResponsable : Bool) : RangoPenaAnios × Option (RangoMultaSBU × Bool) :=
  let p := if ventaLotesSinPermiso then { minima := ⟨7⟩, maxima := ⟨7⟩ } else { minima := ⟨5⟩, maxima := ⟨7⟩ }
  (p, if pjResponsable then some (multaPJTraficoTierrasArt201, true) else none)

/-- Art. 202: receptación (`6–24` meses). -/
def penaReceptacionMesesArt202 : RangoPenaMeses := { minima := ⟨6⟩, maxima := ⟨24⟩ }

def evaluarReceptacionArt202 (conoceOrigenIlicito : Bool) : Option RangoPenaMeses :=
  if conoceOrigenIlicito then some penaReceptacionMesesArt202 else none

/-- Art. 203: comercialización ilícita de bienes policiales o militares (`3–5` años). -/
def penaComercializacionBienesPolicialesArt203 : RangoPenaAnios := { minima := ⟨3⟩, maxima := ⟨5⟩ }

def evaluarComercializacionPolicialArt203 (aSabiendas : Bool) : Option RangoPenaAnios :=
  if aSabiendas then some penaComercializacionBienesPolicialesArt203 else none

/-- Art. 204: daño a bien ajeno (`2–6` meses; `12–36` meses; `36–60` meses; `60–84` meses). -/
def penaDanoBienAjenoMesesArt204 : ModalidadDanoBienAjenoArt204 → RangoPenaMeses
  | .base => { minima := ⟨2⟩, maxima := ⟨6⟩ }
  | .bienPublicoOServicioOCulturalOFuegoMueblesOReunionMasiva => { minima := ⟨12⟩, maxima := ⟨36⟩ }
  | .venenoCorrosivoToxicoOViviendaHabitable => { minima := ⟨36⟩, maxima := ⟨60⟩ }
  | .explosivosEnInmuebles => { minima := ⟨60⟩, maxima := ⟨84⟩ }

/-- Art. 205: insolvencia fraudulenta (`3–5` años; PJ clausura definitiva y multa `50–100` SBU). -/
def multaPJInsolvenciaArt205 : RangoMultaSBU := { minima := ⟨50⟩, maxima := ⟨100⟩ }

def penaInsolvenciaFraudulentaArt205 (pjResponsable : Bool) : RangoPenaAnios × Option (RangoMultaSBU × Bool) :=
  ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, if pjResponsable then some (multaPJInsolvenciaArt205, true) else none)

/-- Art. 206–208: quiebra fraudulenta de comerciante (`1–3` años), de sociedad (`3–5` años) y fraude en quiebra (`6–24` meses). -/
def penaQuiebraComercianteArt206 : RangoPenaAnios := { minima := ⟨1⟩, maxima := ⟨3⟩ }
def penaQuiebraSociedadArt207 : RangoPenaAnios := { minima := ⟨3⟩, maxima := ⟨5⟩ }
def penaFraudeEnQuiebraMesesArt208 : RangoPenaMeses := { minima := ⟨6⟩, maxima := ⟨24⟩ }

def evaluarQuiebraArt206A208 (esSociedad esTerceroOSindico : Bool) : RangoPenaMeses :=
  if esTerceroOSindico then penaFraudeEnQuiebraMesesArt208
  else if esSociedad then ⟨penaQuiebraSociedadArt207.minima.valor * 12⟩ |> fun mn => { minima := mn, maxima := ⟨penaQuiebraSociedadArt207.maxima.valor * 12⟩ }
  else { minima := ⟨penaQuiebraComercianteArt206.minima.valor * 12⟩, maxima := ⟨penaQuiebraComercianteArt206.maxima.valor * 12⟩ }

/-- Art. 208 A: actos lesivos a la propiedad intelectual a escala comercial (`6–12` meses, comiso y multa `8–300` SBU). -/
def sancionPropiedadIntelectualArt208A (aSabiendasEscalaComercial : Bool) : Option (RangoPenaMeses × RangoMultaSBU × Bool) :=
  if aSabiendasEscalaComercial then
    some ({ minima := ⟨6⟩, maxima := ⟨12⟩ }, { minima := ⟨8⟩, maxima := ⟨300⟩ }, true)
  else none

/-- Art. 208 B: actos lesivos a derechos de autor (`6–12` meses, comiso y `8–300` SBU; literal c requiere perjuicio `> 50` SBU). -/
def umbralPerjuicioDerechosAutorSBUArt208B : SBU := ⟨50⟩

def sancionDerechosAutorArt208B
    (esLiteralCReproduccionExcedente : Bool) (perjuicioSBU : SBU) (retransmisionObligatoriaLegal : Bool) : Option (RangoPenaMeses × RangoMultaSBU) :=
  if retransmisionObligatoriaLegal then none
  else if esLiteralCReproduccionExcedente && !decide (perjuicioSBU.cantidad > umbralPerjuicioDerechosAutorSBUArt208B.cantidad) then none
  else some ({ minima := ⟨6⟩, maxima := ⟨12⟩ }, { minima := ⟨8⟩, maxima := ⟨300⟩ })

/-- Art. 208 C: reglas PI y derechos de autor (importación/exportación `> 50` SBU, traslado `5` días, conciliación `> 30` SBU). -/
def umbralImportExportComercialSBUArt208C : SBU := ⟨50⟩
def terminoTrasladoArchivoPIDiasArt208C : Dias := ⟨5⟩
def umbralOrdinarioConciliacionSBUArt208C : SBU := ⟨30⟩

def esEscalaComercialImportExportArt208C (valorSBU : SBU) : Bool :=
  decide (valorSBU.cantidad > umbralImportExportComercialSBUArt208C.cantidad)

def trasladoArchivoPIEnTerminoArt208C (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoTrasladoArchivoPIDiasArt208C.valor)

def superaUmbralOrdinarioConciliacionSBUArt208C (montoInfraccionSBU : SBU) : Bool :=
  decide (montoInfraccionSBU.cantidad > umbralOrdinarioConciliacionSBUArt208C.cantidad)

def procedeConciliacionPIArt208C (cumpleTerminosCodigo : Bool) (_montoInfraccionSBU : SBU) : Bool :=
  cumpleTerminosCodigo

/-- Art. 209: contravención de hurto (valor `≤ 50 %` de 1 SBU -> `15–30` días). -/
def topeContravencionHurtoBpsArt209 : PuntosBase := ⟨5000⟩

def penaContravencionHurtoDiasArt209 (porcentajeUnSBUBps : PuntosBase) : Option RangoPenaDias :=
  if decide (porcentajeUnSBUBps.valor ≤ topeContravencionHurtoBpsArt209.valor) then
    some { minima := ⟨15⟩, maxima := ⟨30⟩ }
  else none

/-- Art. 210: contravención de abigeato (valor `≤ 1` SBU -> `15–30` días). -/
def topeContravencionAbigeatoSBUArt210 : SBU := ⟨1⟩

def penaContravencionAbigeatoDiasArt210 (valorEnSBU : SBU) : Option RangoPenaDias :=
  if decide (valorEnSBU.cantidad ≤ topeContravencionAbigeatoSBUArt210.cantidad) then
    some { minima := ⟨15⟩, maxima := ⟨30⟩ }
  else none

/-- Art. 211: supresión, alteración o suposición de identidad y estado civil (`1–3` años; sobre niña o niño `3–5` años). -/
def penaAlteracionIdentidadArt211 (sobreNinaONino : Bool) : RangoPenaAnios :=
  if sobreNinaONino then { minima := ⟨3⟩, maxima := ⟨5⟩ } else { minima := ⟨1⟩, maxima := ⟨3⟩ }

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque02 (114/114 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-104", categoria := .regla_determinista, resumen := "Comercialización de pornografía con NNA sancionada de 10 a 13 años.", funcionesAsociadas := ["penaComercializacionPornografiaNNAArt104", "evaluarPornografiaComercialArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Trabajos forzados y explotación laboral (10–13 años; umbral de edad 15 años).", funcionesAsociadas := ["configuraTrabajoForzadoPorEdadArt105", "penaTrabajoForzadoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Promesa de matrimonio o unión de hecho servil sancionada de 10 a 13 años.", funcionesAsociadas := ["penaMatrimonioServilArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Adopción ilegal sancionada de 10 a 13 años.", funcionesAsociadas := ["penaAdopcionIlegalArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Empleo o sometimiento a mendicidad sancionado de 10 a 13 años.", funcionesAsociadas := ["penaMendicidadArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Sanción a persona jurídica por explotación: extinción y multa de 10 a 1000 SBU.", funcionesAsociadas := ["sancionPJExplotacionArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Disposiciones comunes de trata y explotación: suspensión cautelar (4to/2do grado) e irrelevancia de consentimiento.", funcionesAsociadas := ["suspenderCuidadoCautelarArt110", "consentimientoOAtenuanteTemorAplicaArt110"] }
  , { unidadId := "art-111", categoria := .definicion, resumen := "Definición de personas protegidas por el Derecho Internacional Humanitario.", funcionesAsociadas := ["PersonaProtegidaDIHArt111", "esPersonaProtegidaDIHArt111"] }
  , { unidadId := "art-112", categoria := .definicion, resumen := "Definición de bienes protegidos por el Derecho Internacional Humanitario.", funcionesAsociadas := ["BienProtegidoDIHArt112", "esBienProtegidoDIHArt112"] }
  , { unidadId := "art-113", categoria := .definicion, resumen := "Definición de armas prohibidas conforme a los Convenios de Ginebra y DIH.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Ámbito temporal de aplicación en conflicto armado independientemente de declaratoria formal.", funcionesAsociadas := ["aplicaNormasConflictoArmadoArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Homicidio de persona protegida en conflicto armado sancionado de 22 a 26 años.", funcionesAsociadas := ["penaHomicidioPersonaProtegidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Atentado a la integridad sexual y reproductiva de persona protegida aumentado en un tercio.", funcionesAsociadas := ["penaSexualPersonaProtegidaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Lesiones a persona protegida con penas máximas de lesiones aumentadas en un medio.", funcionesAsociadas := ["penaLesionesPersonaProtegidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Mutilación o experimentos médicos en persona protegida sancionados de 13 a 16 años.", funcionesAsociadas := ["penaMutilacionExperimentosDIHArt118", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Tortura y tratos crueles en persona protegida sancionados de 13 a 16 años.", funcionesAsociadas := ["penaTorturaDIHArt119", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Castigos colectivos en persona protegida sancionados de 13 a 16 años.", funcionesAsociadas := ["penaCastigosColectivosDIHArt120", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Métodos prohibidos en conflicto armado sancionados de 13 a 16 años.", funcionesAsociadas := ["penaMetodosProhibidosDIHArt121", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Utilización de armas prohibidas en conflicto armado sancionada de 13 a 16 años.", funcionesAsociadas := ["penaArmasProhibidasDIHArt122", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Ataque contra bienes protegidos en conflicto armado sancionado de 13 a 16 años.", funcionesAsociadas := ["penaAtaqueBienesProtegidosDIHArt123", "evaluarPenaDIH13A16Art118A123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Obstaculización de tareas sanitarias y humanitarias sancionada de 10 a 13 años.", funcionesAsociadas := ["penaObstaculizacionSanitariaDIHArt124", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Privación de libertad o deportación de persona protegida sancionada de 10 a 13 años.", funcionesAsociadas := ["penaPrivacionLibertadDIHArt125", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Ataque a persona protegida con fines terroristas sancionado de 10 a 13 años.", funcionesAsociadas := ["penaAtaqueTerroristaDIHArt126", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Reclutamiento de NNA en conflicto o grupos armados sancionado de 22 a 26 años.", funcionesAsociadas := ["penaReclutamientoNNAArt127", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Toma de rehenes en conflicto armado sancionada de 10 a 13 años.", funcionesAsociadas := ["penaTomaRehenesDIHArt128", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Infracciones contra prisioneros de guerra y participantes sancionadas de 10 a 13 años.", funcionesAsociadas := ["penaInfraccionesParticipantesDIHArt129", "evaluarPenaDIH124A129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Traslado de población ocupante sancionado de 7 a 10 años salvo protección de derechos.", funcionesAsociadas := ["penaTrasladoOcupanteDIHArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Abolición o suspensión de derechos de personas protegidas sancionada de 7 a 10 años.", funcionesAsociadas := ["penaAbolicionDerechosDIHArt131", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Técnicas de modificación ambiental con fines militares sancionadas de 7 a 10 años.", funcionesAsociadas := ["penaModificacionAmbientalDIHArt132", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Denegación de garantías del debido proceso a persona protegida sancionada de 5 a 7 años.", funcionesAsociadas := ["penaDenegacionGarantiasDIHArt133", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Omisión de medidas de socorro y asistencia humanitaria sancionada de 5 a 7 años.", funcionesAsociadas := ["penaOmisionSocorroDIHArt134", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Omisión de medidas de protección a población civil sancionada de 5 a 7 años.", funcionesAsociadas := ["penaOmisionProteccionDIHArt135", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Imposición de contribuciones arbitrarias en conflicto armado sancionada de 5 a 7 años.", funcionesAsociadas := ["penaContribucionesArbitrariasDIHArt136", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Prolongación de hostilidades tras acuerdo de paz o tregua sancionada de 5 a 7 años.", funcionesAsociadas := ["penaProlongacionHostilidadesDIHArt137", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Destrucción o confiscación de bienes de parte adversa (3–5 años) salvo necesidad militar imperativa.", funcionesAsociadas := ["penaDestruccionBienesDIHArt138", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Abuso de emblemas de Cruz Roja, Media Luna o Cristal Rojo sancionado de 1 a 3 años.", funcionesAsociadas := ["penaAbusoEmblemasDIHArt139", "evaluarPenaDIH131A139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Asesinato sancionado de 26 a 30 años bajo diez circunstancias calificantes.", funcionesAsociadas := ["penaAsesinatoArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Femicidio sancionado con pena privativa de libertad de 22 a 26 años.", funcionesAsociadas := ["penaFemicidioArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Circunstancias agravantes de femicidio imponen el máximo de la pena (26 años).", funcionesAsociadas := ["penaFemicidioAgravadoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Sicariato sancionado de 26 a 30 años y sola publicidad u oferta de 7 a 10 años.", funcionesAsociadas := ["penaSicariatoArt143"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Homicidio culposo sancionado con pena privativa de libertad de 3 a 5 años.", funcionesAsociadas := ["penaHomicidioCulposoArt145", "evaluarHomicidioCulposoArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Homicidio culposo por mala práctica profesional (1–3 años; acciones innecesarias y peligrosas 3–5 años).", funcionesAsociadas := ["penaHomicidioMalaPracticaArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Aborto con muerte sancionado de 7 a 10 años (consentido) y de 13 a 16 años (no consentido).", funcionesAsociadas := ["penaAbortoConMuerteArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Aborto no consentido sancionado con pena privativa de libertad de 5 a 7 años.", funcionesAsociadas := ["penaAbortoNoConsentidoArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Aborto consentido sancionado de 1 a 3 años (tercero) y de 6 meses a 2 años (mujer).", funcionesAsociadas := ["penaAbortoConsentidoMesesArt149"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Tortura (7–10 años; agravada 10–13 años en < 18 o > 65 años; omisión servidor 5–7 años).", funcionesAsociadas := ["ModalidadTorturaArt151", "penaTorturaArt151"] }
  , { unidadId := "art-152", categoria := .regla_derrotable, resumen := "Lesiones en cinco tramos según días de incapacidad (4–8d, 9–30d, 31–90d, >90d, permanentes).", funcionesAsociadas := ["rangoBaseLesionesDiasArt152", "rangoBaseLesionesMesesArt152", "penaLesionesEvaluadaArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Abandono de persona (1–3 años; lesiones art. 152 + 1/3; muerte 16–19 años).", funcionesAsociadas := ["penaAbandonoPersonaMesesArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Intimidación sancionada de 1 a 3 años y de 3 a 5 años contra servidor público.", funcionesAsociadas := ["penaIntimidacionArt154"] }
  , { unidadId := "art-154-1", categoria := .regla_determinista, resumen := "Instigación al suicidio sancionada de 1 a 3 años cuando la influencia es determinante.", funcionesAsociadas := ["penaInstigacionSuicidioArt154_1"] }
  , { unidadId := "art-154-2", categoria := .regla_determinista, resumen := "Hostigamiento (6–12 meses; víctima < 18 o discapacidad 1–3 años; máximo si autolesiones).", funcionesAsociadas := ["penaHostigamientoMesesArt154_2"] }
  , { unidadId := "art-155", categoria := .definicion, resumen := "Definición de violencia contra la mujer y miembros del núcleo familiar hasta 2do grado de afinidad.", funcionesAsociadas := ["esMiembroNucleoFamiliarArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Violencia física contra mujer o núcleo familiar sancionada con lesiones art. 152 aumentadas en 1/3.", funcionesAsociadas := ["penaViolenciaFisicaFamiliarMesesArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Violencia psicológica sancionada de 6 meses a 1 año y de 1 a 3 años en grupos prioritarios.", funcionesAsociadas := ["penaViolenciaPsicologicaMesesArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Violencia sexual contra mujer o núcleo familiar impone máximo de pena en NNA, adultos mayores o discapacidad.", funcionesAsociadas := ["aplicaMaximoViolenciaSexualFamiliarArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Contravenciones de violencia familiar: daño ≤ 3 días (15–30d), 5–10d o 60–120h, 40–80h y 50–100h.", funcionesAsociadas := ["ModalidadContravencionFamiliarArt159", "ResultadoContravencionFamiliarArt159", "sancionContravencionViolenciaFamiliarArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Privación ilegal de libertad por servidor público (1–3 años; lugar no destinado 3–5 años).", funcionesAsociadas := ["penaPrivacionIlegalServidorArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Secuestro sancionado con pena privativa de libertad de 5 a 7 años.", funcionesAsociadas := ["penaSecuestroArt161", "evaluarSecuestroArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Secuestro extorsivo (13–16 años; máximo + 1/3 si > 8 días o < 18 / > 65 / 4to-2do grado; muerte 26–30 años).", funcionesAsociadas := ["penaSecuestroExtorsivoMesesArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Simulación de secuestro sancionada de 6 meses a 2 años.", funcionesAsociadas := ["penaSimulacionSecuestroMesesArt163", "evaluarSimulacionSecuestroArt163"] }
  , { unidadId := "art-163-1", categoria := .regla_determinista, resumen := "Desaparición involuntaria (7–10 años; > 8 días o < 18 / > 65 10–13 años; muerte 22–26 años).", funcionesAsociadas := ["penaDesaparicionInvoluntariaArt163_1"] }
  , { unidadId := "art-163-2", categoria := .regla_determinista, resumen := "Desplazamiento forzado interno por delincuencia organizada sancionado de 7 a 10 años.", funcionesAsociadas := ["penaDesplazamientoForzadoArt163_2"] }
  , { unidadId := "art-163-3", categoria := .regla_determinista, resumen := "Confinamiento forzado por GDO restringiendo movilidad de 2 o más habitantes (5–7 años).", funcionesAsociadas := ["penaConfinamientoForzadoArt163_3"] }
  , { unidadId := "art-163-2-innum-1", categoria := .regla_determinista, resumen := "Matrimonio o unión de hecho forzada (3–5 años; < 18 años o incapacidad o poder 5–7 años).", funcionesAsociadas := ["penaMatrimonioForzadoArt163_2_innum1"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Inseminación no consentida (5–7 años; víctima < 18 años o incapacidad 7–10 años).", funcionesAsociadas := ["penaInseminacionNoConsentidaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Privación forzada de capacidad de reproducción (7–10 años; < 18 años o incapacidad 10–13 años).", funcionesAsociadas := ["penaPrivacionReproduccionArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Acoso sexual y ciberacoso sexual (1–5 años; < 18 años 3–5 años; máximo y aumento en 1/3).", funcionesAsociadas := ["penaAcosoSexualMesesArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Estupro: autor > 18 años con víctima > 14 y < 18 años mediante engaño (1–3 años).", funcionesAsociadas := ["configuraEstuproArt167", "penaEstuproArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Distribución de material pornográfico a NNA sancionada de 1 a 3 años.", funcionesAsociadas := ["penaDistribucionPornografiaNNAArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Corrupción de NNA: exposición nociva (1–3 años) e ingreso a prostíbulos/pornografía (3–5 años).", funcionesAsociadas := ["penaCorrupcionNNAArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Abuso sexual (3–5 años; < 14 años o discapacidad 7–10 años; < 6 años 10–13 años; máximo si transmitido).", funcionesAsociadas := ["penaAbusoSexualArt170"] }
  , { unidadId := "art-171-1", categoria := .regla_determinista, resumen := "Violación incestuosa hasta 4to grado consanguinidad o 2do afinidad (máximo art. 171; muerte 22–26 años).", funcionesAsociadas := ["configuraViolacionIncestuosaArt171_1", "penaViolacionIncestuosaArt171_1"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Utilización de < 18, > 65 o personas con discapacidad para exhibición sexual (7–10 años).", funcionesAsociadas := ["penaExhibicionPersonasVulnerablesArt172"] }
  , { unidadId := "art-172-1", categoria := .regla_determinista, resumen := "Extorsión sexual mediante violencia, amenaza o chantaje sancionada de 3 a 5 años.", funcionesAsociadas := ["penaExtorsionSexualArt172_1", "evaluarExtorsionSexualArt172_1"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Contacto sexual telemático con < 18 años (1–3 años; coacción o suplantación 3–5 años).", funcionesAsociadas := ["penaContactoSexualElectronicoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Oferta de servicios sexuales con < 18 años por medios electrónicos (7–10 años).", funcionesAsociadas := ["penaOfertaSexualMenoresArt174"] }
  , { unidadId := "art-176", categoria := .regla_derrotable, resumen := "Discriminación (1–3 años; servidor público 3–5 años) salvo políticas de acción afirmativa.", funcionesAsociadas := ["penaDiscriminacionArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Actos de odio (1–3 años; heridas lesiones + 1/3; muerte 22–26 años).", funcionesAsociadas := ["penaActosDeOdioMesesArt177"] }
  , { unidadId := "art-178", categoria := .regla_derrotable, resumen := "Violación a la intimidad (1–3 años) salvo intervención personal o información pública.", funcionesAsociadas := ["penaViolacionIntimidadArt178"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Difusión de información de circulación restringida sancionada de 1 a 3 años.", funcionesAsociadas := ["penaDifusionInfoRestringidaArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Violación de propiedad privada (6–12 meses; violencia 1–3 años; servidor público 3–5 años).", funcionesAsociadas := ["penaViolacionDomicilioMesesArt181"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Calumnia (6–24 meses) con exención por defensa judicial, veracidad o retractación oportuna.", funcionesAsociadas := ["penaCalumniaMesesArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Restricción violenta a la libertad de expresión sancionada de 6 meses a 2 años.", funcionesAsociadas := ["penaRestriccionExpresionArt183", "evaluarRestriccionExpresionOCultoArt183A184"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Restricción violenta a la libertad de culto sancionada de 6 meses a 2 años.", funcionesAsociadas := ["penaRestriccionCultoArt184", "evaluarRestriccionExpresionOCultoArt183A184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Extorsión en tres niveles: 3–5a (20–24 SBU), 5–7a (24–40 SBU) y 7–10a (40–80 SBU).", funcionesAsociadas := ["NivelExtorsionArt185", "clasificarNivelExtorsionArt185", "penaExtorsionArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Estafa (5–7 años; > 2 víctimas o ≥ 50 SBU 7–10 años; aforo 30–90 días; PJ 100–200 SBU).", funcionesAsociadas := ["ModalidadEstafaArt186", "ResultadoEstafaArt186", "clasificarEstafaArt186", "penaEstafaArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Abuso de confianza sancionado con pena privativa de libertad de 1 a 3 años.", funcionesAsociadas := ["penaAbusoConfianzaArt187", "evaluarAbusoConfianzaArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Aprovechamiento ilícito de servicios públicos (6–24 meses; servidor máximo; prestación ilegal 1–3 años).", funcionesAsociadas := ["penaServiciosPublicosIlicitosMesesArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Robo en cinco supuestos (3–5a/10–20 SBU, 5–7a/20–40 SBU, 7–10a/40–80 SBU, 10–13a/80–120 SBU y muerte 22–26a).", funcionesAsociadas := ["NivelRoboArt189", "penaRoboArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Apropiación fraudulenta por medios electrónicos sancionada de 1 a 3 años.", funcionesAsociadas := ["penaFraudeElectronicoArt190", "evaluarDelitosElectronicosYMovilesArt190A194"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Reprogramación o modificación de identificación de terminales móviles sancionada de 1 a 3 años.", funcionesAsociadas := ["penaReprogramacionMovilesArt191", "evaluarDelitosElectronicosYMovilesArt190A194"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Comercialización de bases de datos de identificación de móviles sancionada de 1 a 3 años.", funcionesAsociadas := ["penaComercializacionBasesIMEIArt192", "evaluarDelitosElectronicosYMovilesArt190A194"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Reemplazo de etiquetas de fabricación de terminales móviles sancionado de 1 a 3 años.", funcionesAsociadas := ["penaReemplazoEtiquetasMovilesArt193", "evaluarDelitosElectronicosYMovilesArt190A194"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Comercialización ilícita de terminales móviles sancionada de 1 a 3 años.", funcionesAsociadas := ["penaComercializacionMovilesArt194", "evaluarDelitosElectronicosYMovilesArt190A194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Posesión de infraestructura para alterar móviles (1–3 años) salvo apertura de bandas.", funcionesAsociadas := ["penaPosesionInfraestructuraMovilesArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Hurto (6–24 meses) y máximo aumentado en un tercio (32 meses) sobre bienes públicos.", funcionesAsociadas := ["penaHurtoMesesArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Hurto de bienes policiales o militares (3–5 años material bélico; 1–3 años medicinas/víveres).", funcionesAsociadas := ["penaHurtoPolicialMilitarArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Apropiación de bienes requisados por policía o militar sancionada con el máximo de la pena.", funcionesAsociadas := ["penaApropiacionRequisicionArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Abigeato (1–3, 3–5, 5–7 y 22–26 años si hay muerte, más comiso).", funcionesAsociadas := ["ModalidadAbigeatoArt199", "penaAbigeatoArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Usurpación sancionada de 6 meses a 2 años y de 1 a 3 años con intimidación o violencia.", funcionesAsociadas := ["penaUsurpacionMesesArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Ocupación ilegal o tráfico de tierras (5–7 años; máximo por loteo ilegal; PJ extinción y 100–200 SBU).", funcionesAsociadas := ["penaTraficoTierrasArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Receptación de bienes producto de hurto, robo o abigeato sancionada de 6 meses a 2 años.", funcionesAsociadas := ["penaReceptacionMesesArt202", "evaluarReceptacionArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Comercialización ilícita de bienes policiales o militares sancionada de 3 a 5 años.", funcionesAsociadas := ["penaComercializacionBienesPolicialesArt203", "evaluarComercializacionPolicialArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Daño a bien ajeno en cuatro escalas (2–6 meses, 1–3 años, 3–5 años y 5–7 años).", funcionesAsociadas := ["ModalidadDanoBienAjenoArt204", "penaDanoBienAjenoMesesArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Insolvencia fraudulenta (3–5 años; PJ clausura definitiva y multa de 50 a 100 SBU).", funcionesAsociadas := ["penaInsolvenciaFraudulentaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Quiebra fraudulenta de comerciante sancionada de 1 a 3 años.", funcionesAsociadas := ["penaQuiebraComercianteArt206", "evaluarQuiebraArt206A208"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Quiebra fraudulenta de sociedad o persona jurídica sancionada de 3 a 5 años.", funcionesAsociadas := ["penaQuiebraSociedadArt207", "evaluarQuiebraArt206A208"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Fraude de terceros, acreedores o síndico en quiebra sancionado de 6 meses a 2 años.", funcionesAsociadas := ["penaFraudeEnQuiebraMesesArt208", "evaluarQuiebraArt206A208"] }
  , { unidadId := "art-208-a", categoria := .regla_determinista, resumen := "Actos lesivos a la propiedad intelectual a escala comercial (6–12 meses, comiso y multa 8–300 SBU).", funcionesAsociadas := ["sancionPropiedadIntelectualArt208A"] }
  , { unidadId := "art-208-b", categoria := .regla_determinista, resumen := "Actos lesivos a derechos de autor a escala comercial (6–12 meses, comiso, 8–300 SBU y umbral > 50 SBU).", funcionesAsociadas := ["sancionDerechosAutorArt208B"] }
  , { unidadId := "art-208-c", categoria := .regla_mixta, resumen := "Reglas PI y derechos de autor: importación/exportación > 50 SBU, traslado 5 días y conciliación > 30 SBU.", funcionesAsociadas := ["esEscalaComercialImportExportArt208C", "trasladoArchivoPIEnTerminoArt208C", "superaUmbralOrdinarioConciliacionSBUArt208C", "procedeConciliacionPIArt208C"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Contravención de hurto hasta el 50 % de 1 SBU sancionada de 15 a 30 días.", funcionesAsociadas := ["penaContravencionHurtoDiasArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Contravención de abigeato hasta 1 SBU sancionada de 15 a 30 días.", funcionesAsociadas := ["penaContravencionAbigeatoDiasArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Supresión, alteración o suposición de identidad y estado civil (1–3 años; niña o niño 3–5 años).", funcionesAsociadas := ["penaAlteracionIdentidadArt211"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b2_consentimiento_trata_nunca_atenua_art110 :
    ∀ (b : Bool), consentimientoOAtenuanteTemorAplicaArt110 b = false := by
  intro b
  rfl

theorem thm_coip_b2_accion_terapeutica_licita_no_punible_art152 :
    ∀ (d : Dias) (p cm cu : Bool),
      penaLesionesEvaluadaArt152 d p cm cu true = none := by
  intro d p cm cu
  rfl

theorem thm_coip_b2_lesion_menor_a_4_dias_fuera_de_tipo_art152 :
    ∀ (d : Dias),
      d.valor < 4 → rangoBaseLesionesDiasArt152 d false = none := by
  intro d hd
  unfold rangoBaseLesionesDiasArt152 diasMinLesionesArt152
  have h1 : ¬ (d.valor < 4) = false := by simp [hd]
  simp [hd]

theorem thm_coip_b2_estupro_exige_autor_mayor_18_art167 :
    ∀ (ea ev : Anios) (eng : Bool),
      ea.valor ≤ 18 → configuraEstuproArt167 ea ev eng = false := by
  intro ea ev eng hea
  unfold configuraEstuproArt167 edadAutorEstuproAniosArt167
  have hgt : ¬ (ea.valor > 18) := by omega
  simp [hgt]

theorem thm_coip_b2_accion_afirmativa_exenta_discriminacion_art176 :
    ∀ (serv : Bool), penaDiscriminacionArt176 true serv = none := by
  intro serv
  rfl

theorem thm_coip_b2_hurto_superior_50_porciento_sbu_no_es_contravencion_art209 :
    ∀ (bps : PuntosBase),
      bps.valor > 5000 → penaContravencionHurtoDiasArt209 bps = none := by
  intro bps h
  unfold penaContravencionHurtoDiasArt209 topeContravencionHurtoBpsArt209
  have hle : ¬ (bps.valor ≤ 5000) := by omega
  simp [hle]

theorem thm_coip_b2_sexual_persona_protegida_aumenta_pena_art116 :
    ∀ (m : Meses),
      m.valor ≤ (penaSexualPersonaProtegidaArt116 m).valor := by
  intro m
  unfold penaSexualPersonaProtegidaArt116
  exact Nat.le_add_right m.valor (m.valor / 3)

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    evaluarPornografiaComercialArt104 true = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPornografiaComercialArt104 false = none ∧
    configuraTrabajoForzadoPorEdadArt105 ⟨14⟩ false = true ∧
    configuraTrabajoForzadoPorEdadArt105 ⟨15⟩ false = false ∧
    configuraTrabajoForzadoPorEdadArt105 ⟨15⟩ true = true ∧
    penaTrabajoForzadoArt105 true = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaMatrimonioServilArt106 true = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaAdopcionIlegalArt107 true = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaMendicidadArt108 true = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    sancionPJExplotacionArt109 true = some ({ minima := ⟨10⟩, maxima := ⟨1000⟩ }, true) ∧
    sancionPJExplotacionArt109 false = none ∧
    suspenderCuidadoCautelarArt110 4 0 false = true ∧
    suspenderCuidadoCautelarArt110 5 0 false = false ∧
    suspenderCuidadoCautelarArt110 0 2 false = true ∧
    suspenderCuidadoCautelarArt110 0 3 false = false ∧
    consentimientoOAtenuanteTemorAplicaArt110 true = false ∧
    esPersonaProtegidaDIHArt111 .poblacionCivil = true ∧
    esBienProtegidoDIHArt112 .caracterCivilNoObjetivoMilitar = true ∧
    aplicaNormasConflictoArmadoArt114 true false = true ∧
    aplicaNormasConflictoArmadoArt114 true true = false ∧
    penaHomicidioPersonaProtegidaArt115 true = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaSexualPersonaProtegidaArt116 ⟨12⟩ = ⟨16⟩ ∧
    penaLesionesPersonaProtegidaArt117 ⟨12⟩ = ⟨18⟩ ∧
    evaluarPenaDIH13A16Art118A123 118 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 119 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 120 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 121 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 122 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 123 = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    evaluarPenaDIH13A16Art118A123 124 = none ∧
    evaluarPenaDIH124A129 124 = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPenaDIH124A129 125 = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPenaDIH124A129 126 = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPenaDIH124A129 127 = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    evaluarPenaDIH124A129 128 = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPenaDIH124A129 129 = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    evaluarPenaDIH124A129 130 = none := by
  decide

example :
    penaTrasladoOcupanteDIHArt130 false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaTrasladoOcupanteDIHArt130 true = none ∧
    evaluarPenaDIH131A139 131 false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    evaluarPenaDIH131A139 132 false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    evaluarPenaDIH131A139 133 false = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    evaluarPenaDIH131A139 134 false = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    evaluarPenaDIH131A139 135 false = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    evaluarPenaDIH131A139 136 false = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    evaluarPenaDIH131A139 137 false = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    evaluarPenaDIH131A139 138 false = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    evaluarPenaDIH131A139 138 true = none ∧
    evaluarPenaDIH131A139 139 false = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarPenaDIH131A139 140 false = none ∧
    penaAsesinatoArt140 true = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    penaFemicidioAgravadoArt142 false = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaFemicidioAgravadoArt142 true = { minima := ⟨26⟩, maxima := ⟨26⟩ } ∧
    penaSicariatoArt143 false = { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    penaSicariatoArt143 true = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    evaluarHomicidioCulposoArt145 true = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaHomicidioMalaPracticaArt146 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaHomicidioMalaPracticaArt146 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaAbortoConMuerteArt147 true = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaAbortoConMuerteArt147 false = { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaAbortoNoConsentidoArt148 true = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaAbortoConsentidoMesesArt149 false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaAbortoConsentidoMesesArt149 true = { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaTorturaArt151 .base ⟨17⟩ = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaTorturaArt151 .base ⟨18⟩ = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaTorturaArt151 .base ⟨65⟩ = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaTorturaArt151 .base ⟨66⟩ = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaTorturaArt151 .agravadaTecnicoOServidorPublicoOIdentidadOVulnerable ⟨30⟩ = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaTorturaArt151 .omisionServidorPublicoCompetente ⟨30⟩ = { minima := ⟨5⟩, maxima := ⟨7⟩ } := by
  decide

example :
    penaLesionesEvaluadaArt152 ⟨3⟩ false false false false = none ∧
    penaLesionesEvaluadaArt152 ⟨4⟩ false false false false = some { minima := ⟨30⟩, maxima := ⟨60⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨8⟩ false false false false = some { minima := ⟨30⟩, maxima := ⟨60⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨9⟩ false false false false = some { minima := ⟨60⟩, maxima := ⟨365⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨30⟩ false false false false = some { minima := ⟨60⟩, maxima := ⟨365⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨31⟩ false false false false = some { minima := ⟨365⟩, maxima := ⟨1095⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨90⟩ false false false false = some { minima := ⟨365⟩, maxima := ⟨1095⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨91⟩ false false false false = some { minima := ⟨1095⟩, maxima := ⟨1825⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨10⟩ true false false false = some { minima := ⟨1825⟩, maxima := ⟨2555⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨8⟩ false true false false = some { minima := ⟨80⟩, maxima := ⟨80⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨8⟩ false false true false = some { minima := ⟨7⟩, maxima := ⟨7⟩ } ∧
    penaLesionesEvaluadaArt152 ⟨8⟩ false false false true = none ∧
    rangoBaseLesionesMesesArt152 ⟨3⟩ false = none ∧
    rangoBaseLesionesMesesArt152 ⟨4⟩ false = some { minima := ⟨1⟩, maxima := ⟨2⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨8⟩ false = some { minima := ⟨1⟩, maxima := ⟨2⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨9⟩ false = some { minima := ⟨2⟩, maxima := ⟨12⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨30⟩ false = some { minima := ⟨2⟩, maxima := ⟨12⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨31⟩ false = some { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨90⟩ false = some { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨91⟩ false = some { minima := ⟨36⟩, maxima := ⟨60⟩ } ∧
    rangoBaseLesionesMesesArt152 ⟨10⟩ true = some { minima := ⟨60⟩, maxima := ⟨84⟩ } ∧
    penaAbandonoPersonaMesesArt153 false false ⟨0⟩ false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaAbandonoPersonaMesesArt153 true false ⟨0⟩ false = { minima := ⟨192⟩, maxima := ⟨228⟩ } ∧
    penaIntimidacionArt154 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaIntimidacionArt154 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaInstigacionSuicidioArt154_1 true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaHostigamientoMesesArt154_2 ⟨17⟩ false false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaHostigamientoMesesArt154_2 ⟨18⟩ false false = { minima := ⟨6⟩, maxima := ⟨12⟩ } ∧
    penaHostigamientoMesesArt154_2 ⟨18⟩ false true = { minima := ⟨12⟩, maxima := ⟨12⟩ } ∧
    esMiembroNucleoFamiliarArt155 2 false = true ∧
    esMiembroNucleoFamiliarArt155 3 false = false ∧
    penaViolenciaFisicaFamiliarMesesArt156 ⟨31⟩ false = some { minima := ⟨16⟩, maxima := ⟨48⟩ } ∧
    penaViolenciaPsicologicaMesesArt157 false = { minima := ⟨6⟩, maxima := ⟨12⟩ } ∧
    penaViolenciaPsicologicaMesesArt157 true = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    aplicaMaximoViolenciaSexualFamiliarArt158 true = true := by
  decide

example :
    sancionContravencionViolenciaFamiliarArt159 .lesionHastaTresDias ⟨3⟩ = some (.prisionDias { minima := ⟨15⟩, maxima := ⟨30⟩ }) ∧
    sancionContravencionViolenciaFamiliarArt159 .lesionHastaTresDias ⟨4⟩ = none ∧
    sancionContravencionViolenciaFamiliarArt159 .agresionFisicaSinLesion ⟨0⟩ = some (.prisionOTtrabajoComunitario { minima := ⟨5⟩, maxima := ⟨10⟩ } { minima := ⟨60⟩, maxima := ⟨120⟩ }) ∧
    sancionContravencionViolenciaFamiliarArt159 .sustraccionDestruccionBienes ⟨0⟩ = some (.trabajoComunitario { minima := ⟨40⟩, maxima := ⟨80⟩ }) ∧
    sancionContravencionViolenciaFamiliarArt159 .improperiosDeshonra ⟨0⟩ = some (.trabajoComunitario { minima := ⟨50⟩, maxima := ⟨100⟩ }) ∧
    penaPrivacionIlegalServidorArt160 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaPrivacionIlegalServidorArt160 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    evaluarSecuestroArt161 true = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨8⟩ ⟨30⟩ 0 0 false = { minima := ⟨156⟩, maxima := ⟨192⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨9⟩ ⟨30⟩ 0 0 false = { minima := ⟨256⟩, maxima := ⟨256⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨17⟩ 0 0 false = { minima := ⟨256⟩, maxima := ⟨256⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨18⟩ 0 0 false = { minima := ⟨156⟩, maxima := ⟨192⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨65⟩ 0 0 false = { minima := ⟨156⟩, maxima := ⟨192⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨66⟩ 0 0 false = { minima := ⟨256⟩, maxima := ⟨256⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨30⟩ 4 0 false = { minima := ⟨256⟩, maxima := ⟨256⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨30⟩ 5 0 false = { minima := ⟨156⟩, maxima := ⟨192⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨30⟩ 0 2 false = { minima := ⟨256⟩, maxima := ⟨256⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 false ⟨5⟩ ⟨30⟩ 0 3 false = { minima := ⟨156⟩, maxima := ⟨192⟩ } ∧
    penaSecuestroExtorsivoMesesArt162 true ⟨5⟩ ⟨30⟩ 0 0 false = { minima := ⟨312⟩, maxima := ⟨360⟩ } ∧
    evaluarSimulacionSecuestroArt163 true = some { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨8⟩ ⟨30⟩ false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨9⟩ ⟨30⟩ false = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨5⟩ ⟨17⟩ false = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨5⟩ ⟨18⟩ false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨5⟩ ⟨65⟩ false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 false ⟨5⟩ ⟨66⟩ false = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaDesaparicionInvoluntariaArt163_1 true ⟨5⟩ ⟨30⟩ false = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaDesplazamientoForzadoArt163_2 true = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaConfinamientoForzadoArt163_3 true 1 = none ∧
    penaConfinamientoForzadoArt163_3 true 2 = some { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaConfinamientoForzadoArt163_3 true 3 = some { minima := ⟨5⟩, maxima := ⟨7⟩ } := by
  decide

example :
    penaMatrimonioForzadoArt163_2_innum1 ⟨17⟩ false = { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaMatrimonioForzadoArt163_2_innum1 ⟨18⟩ false = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaInseminacionNoConsentidaArt164 ⟨17⟩ false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaInseminacionNoConsentidaArt164 ⟨18⟩ false = { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaPrivacionReproduccionArt165 false ⟨17⟩ false = some { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaPrivacionReproduccionArt165 false ⟨18⟩ false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaAcosoSexualMesesArt166 ⟨17⟩ false false false = { minima := ⟨36⟩, maxima := ⟨60⟩ } ∧
    penaAcosoSexualMesesArt166 ⟨18⟩ false false false = { minima := ⟨12⟩, maxima := ⟨60⟩ } ∧
    penaAcosoSexualMesesArt166 ⟨18⟩ false true true = { minima := ⟨80⟩, maxima := ⟨80⟩ } ∧
    penaEstuproArt167 ⟨18⟩ ⟨16⟩ true = none ∧
    penaEstuproArt167 ⟨19⟩ ⟨14⟩ true = none ∧
    penaEstuproArt167 ⟨19⟩ ⟨15⟩ true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaEstuproArt167 ⟨19⟩ ⟨17⟩ true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaEstuproArt167 ⟨19⟩ ⟨18⟩ true = none ∧
    penaDistribucionPornografiaNNAArt168 true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaCorrupcionNNAArt169 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaCorrupcionNNAArt169 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaAbusoSexualArt170 ⟨5⟩ false false = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaAbusoSexualArt170 ⟨6⟩ false false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaAbusoSexualArt170 ⟨13⟩ false false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaAbusoSexualArt170 ⟨14⟩ false false = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaAbusoSexualArt170 ⟨14⟩ false true = { minima := ⟨5⟩, maxima := ⟨5⟩ } ∧
    configuraViolacionIncestuosaArt171_1 false 4 0 = true ∧
    configuraViolacionIncestuosaArt171_1 false 5 0 = false ∧
    configuraViolacionIncestuosaArt171_1 false 0 2 = true ∧
    configuraViolacionIncestuosaArt171_1 false 0 3 = false ∧
    penaViolacionIncestuosaArt171_1 true = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaExhibicionPersonasVulnerablesArt172 ⟨17⟩ false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaExhibicionPersonasVulnerablesArt172 ⟨18⟩ false = none ∧
    penaExhibicionPersonasVulnerablesArt172 ⟨65⟩ false = none ∧
    penaExhibicionPersonasVulnerablesArt172 ⟨66⟩ false = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    evaluarExtorsionSexualArt172_1 true = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaContactoSexualElectronicoArt173 ⟨17⟩ false false = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaContactoSexualElectronicoArt173 ⟨17⟩ false true = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaContactoSexualElectronicoArt173 ⟨18⟩ false false = none ∧
    penaOfertaSexualMenoresArt174 ⟨17⟩ = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaOfertaSexualMenoresArt174 ⟨18⟩ = none := by
  decide

example :
    penaDiscriminacionArt176 true false = none ∧
    penaDiscriminacionArt176 false false = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaDiscriminacionArt176 false true = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaActosDeOdioMesesArt177 false false ⟨0⟩ false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaActosDeOdioMesesArt177 true false ⟨0⟩ false = { minima := ⟨264⟩, maxima := ⟨312⟩ } ∧
    penaViolacionIntimidadArt178 false false = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaViolacionIntimidadArt178 true false = none ∧
    penaDifusionInfoRestringidaArt180 true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaViolacionDomicilioMesesArt181 false false = { minima := ⟨6⟩, maxima := ⟨12⟩ } ∧
    penaViolacionDomicilioMesesArt181 false true = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaViolacionDomicilioMesesArt181 true false = { minima := ⟨36⟩, maxima := ⟨60⟩ } ∧
    penaCalumniaMesesArt182 false false false = some { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaCalumniaMesesArt182 false true false = none ∧
    evaluarRestriccionExpresionOCultoArt183A184 false true = some { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    evaluarRestriccionExpresionOCultoArt183A184 true true = some { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨17⟩ 0 0 false) = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, { minima := ⟨24⟩, maxima := ⟨40⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨18⟩ 0 0 false) = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, { minima := ⟨20⟩, maxima := ⟨24⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨65⟩ 0 0 false) = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, { minima := ⟨20⟩, maxima := ⟨24⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨66⟩ 0 0 false) = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, { minima := ⟨24⟩, maxima := ⟨40⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨30⟩ 4 0 false) = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, { minima := ⟨24⟩, maxima := ⟨40⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨30⟩ 5 0 false) = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, { minima := ⟨20⟩, maxima := ⟨24⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨30⟩ 0 2 false) = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, { minima := ⟨24⟩, maxima := ⟨40⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨30⟩ 0 3 false) = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, { minima := ⟨20⟩, maxima := ⟨24⟩ }) ∧
    penaExtorsionArt185 (clasificarNivelExtorsionArt185 ⟨30⟩ 0 0 true) = ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, { minima := ⟨40⟩, maxima := ⟨80⟩ }) := by
  decide

example :
    penaEstafaArt186 (clasificarEstafaArt186 2 ⟨49⟩ false false false) false = (.anios { minima := ⟨5⟩, maxima := ⟨7⟩ }, none) ∧
    penaEstafaArt186 (clasificarEstafaArt186 3 ⟨49⟩ false false false) false = (.anios { minima := ⟨7⟩, maxima := ⟨10⟩ }, none) ∧
    penaEstafaArt186 (clasificarEstafaArt186 1 ⟨50⟩ false false false) true = (.anios { minima := ⟨7⟩, maxima := ⟨10⟩ }, some { minima := ⟨100⟩, maxima := ⟨200⟩ }) ∧
    penaEstafaArt186 (clasificarEstafaArt186 1 ⟨10⟩ false false true) false = (.anios { minima := ⟨7⟩, maxima := ⟨7⟩ }, none) ∧
    penaEstafaArt186 (clasificarEstafaArt186 1 ⟨10⟩ false true false) false = (.dias { minima := ⟨30⟩, maxima := ⟨90⟩ }, none) ∧
    evaluarAbusoConfianzaArt187 true = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaServiciosPublicosIlicitosMesesArt188 false false = { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaServiciosPublicosIlicitosMesesArt188 false true = { minima := ⟨24⟩, maxima := ⟨24⟩ } ∧
    penaServiciosPublicosIlicitosMesesArt188 true false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaRoboArt189 .fuerzaEnLasCosas = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, some { minima := ⟨10⟩, maxima := ⟨20⟩ }) ∧
    penaRoboArt189 .violenciaPersonasOArmasOSustancias = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, some { minima := ⟨20⟩, maxima := ⟨40⟩ }) ∧
    penaRoboArt189 .lesionesPermanentesOBienesPublicosNoBelicos = ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, some { minima := ⟨40⟩, maxima := ⟨80⟩ }) ∧
    penaRoboArt189 .materialBelicoSustanciasServidoresOGDO = ({ minima := ⟨10⟩, maxima := ⟨13⟩ }, some { minima := ⟨80⟩, maxima := ⟨120⟩ }) ∧
    penaRoboArt189 .muerteVictima = ({ minima := ⟨22⟩, maxima := ⟨26⟩ }, none) ∧
    evaluarDelitosElectronicosYMovilesArt190A194 190 = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarDelitosElectronicosYMovilesArt190A194 191 = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarDelitosElectronicosYMovilesArt190A194 192 = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarDelitosElectronicosYMovilesArt190A194 193 = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarDelitosElectronicosYMovilesArt190A194 194 = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    evaluarDelitosElectronicosYMovilesArt190A194 195 = none ∧
    penaPosesionInfraestructuraMovilesArt195 false = some { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaPosesionInfraestructuraMovilesArt195 true = none ∧
    penaHurtoMesesArt196 false = { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaHurtoMesesArt196 true = { minima := ⟨32⟩, maxima := ⟨32⟩ } ∧
    penaHurtoPolicialMilitarArt197 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaHurtoPolicialMilitarArt197 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaApropiacionRequisicionArt198 { minima := ⟨1⟩, maxima := ⟨3⟩ } = { minima := ⟨3⟩, maxima := ⟨3⟩ } := by
  decide

example :
    penaAbigeatoArt199 .simpleOAlteracionMarcas = ({ minima := ⟨1⟩, maxima := ⟨3⟩ }, true) ∧
    penaAbigeatoArt199 .conFuerza = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, true) ∧
    penaAbigeatoArt199 .conViolencia = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, true) ∧
    penaAbigeatoArt199 .conMuerte = ({ minima := ⟨22⟩, maxima := ⟨26⟩ }, true) ∧
    penaUsurpacionMesesArt200 false = { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    penaUsurpacionMesesArt200 true = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaTraficoTierrasArt201 false false = ({ minima := ⟨5⟩, maxima := ⟨7⟩ }, none) ∧
    penaTraficoTierrasArt201 true true = ({ minima := ⟨7⟩, maxima := ⟨7⟩ }, some ({ minima := ⟨100⟩, maxima := ⟨200⟩ }, true)) ∧
    evaluarReceptacionArt202 true = some { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    evaluarComercializacionPolicialArt203 true = some { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaDanoBienAjenoMesesArt204 .base = { minima := ⟨2⟩, maxima := ⟨6⟩ } ∧
    penaDanoBienAjenoMesesArt204 .bienPublicoOServicioOCulturalOFuegoMueblesOReunionMasiva = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaDanoBienAjenoMesesArt204 .venenoCorrosivoToxicoOViviendaHabitable = { minima := ⟨36⟩, maxima := ⟨60⟩ } ∧
    penaDanoBienAjenoMesesArt204 .explosivosEnInmuebles = { minima := ⟨60⟩, maxima := ⟨84⟩ } ∧
    penaInsolvenciaFraudulentaArt205 true = ({ minima := ⟨3⟩, maxima := ⟨5⟩ }, some ({ minima := ⟨50⟩, maxima := ⟨100⟩ }, true)) ∧
    evaluarQuiebraArt206A208 false false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    evaluarQuiebraArt206A208 true false = { minima := ⟨36⟩, maxima := ⟨60⟩ } ∧
    evaluarQuiebraArt206A208 false true = { minima := ⟨6⟩, maxima := ⟨24⟩ } ∧
    sancionPropiedadIntelectualArt208A true = some ({ minima := ⟨6⟩, maxima := ⟨12⟩ }, { minima := ⟨8⟩, maxima := ⟨300⟩ }, true) ∧
    sancionDerechosAutorArt208B true ⟨50⟩ false = none ∧
    sancionDerechosAutorArt208B true ⟨51⟩ false = some ({ minima := ⟨6⟩, maxima := ⟨12⟩ }, { minima := ⟨8⟩, maxima := ⟨300⟩ }) ∧
    esEscalaComercialImportExportArt208C ⟨50⟩ = false ∧
    esEscalaComercialImportExportArt208C ⟨51⟩ = true ∧
    trasladoArchivoPIEnTerminoArt208C ⟨5⟩ = true ∧
    trasladoArchivoPIEnTerminoArt208C ⟨6⟩ = false ∧
    superaUmbralOrdinarioConciliacionSBUArt208C ⟨30⟩ = false ∧
    superaUmbralOrdinarioConciliacionSBUArt208C ⟨31⟩ = true ∧
    procedeConciliacionPIArt208C true ⟨31⟩ = true ∧
    procedeConciliacionPIArt208C false ⟨30⟩ = false ∧
    penaContravencionHurtoDiasArt209 ⟨5000⟩ = some { minima := ⟨15⟩, maxima := ⟨30⟩ } ∧
    penaContravencionHurtoDiasArt209 ⟨5001⟩ = none ∧
    penaContravencionAbigeatoDiasArt210 ⟨1⟩ = some { minima := ⟨15⟩, maxima := ⟨30⟩ } ∧
    penaContravencionAbigeatoDiasArt210 ⟨2⟩ = none ∧
    penaAlteracionIdentidadArt211 false = { minima := ⟨1⟩, maxima := ⟨3⟩ } ∧
    penaAlteracionIdentidadArt211 true = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaAbandonoPersonaMesesArt153 false true ⟨0⟩ false = { minima := ⟨12⟩, maxima := ⟨36⟩ } ∧
    penaActosDeOdioMesesArt177 false true ⟨0⟩ false = { minima := ⟨12⟩, maxima := ⟨36⟩ } := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque02
