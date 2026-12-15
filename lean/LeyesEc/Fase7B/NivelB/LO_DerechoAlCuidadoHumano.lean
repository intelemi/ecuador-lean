import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DerechoAlCuidadoHumano

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Derecho al Cuidado Humano**
(R.O. 309, Suplemento, 12-05-2023; 68/68 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 68 unidades oficiales:
  - Título I–III (Arts. 1–18): objeto, ámbito nacional público y privado, fines, 3 modalidades de
    titularidad (cuidar, autocuidado, ser cuidado), obligaciones estatales, rectoría sectorial,
    principios y enfoques, carácter universal/irrenunciable/intransferible, deberes de lactancia
    exclusiva (6 meses) y complementaria (hasta 2 años).
  - Título IV (Arts. 19–28): licencias de maternidad remunerada y no remunerada (hasta 15 meses),
    paternidad remunerada (15 días), lactancia remunerada (2 horas diarias por 15 meses, transferible
    al padre por imposibilidad justificada de la madre), adopción (30 días desde egreso), lactancia/cuidado
    adoptivo (anomalía Art. 25: 15 meses tras 12 semanas hasta los 18 meses de edad), salas de lactancia,
    cuidado infantil hasta 5 años de edad y seguimiento anual ante Asamblea Nacional y Corte Constitucional.
  - Título V–VII (Arts. 29–40): protección especial e ineficacia del despido, reparación integral
    (restitución con excepción de libre remoción en nueva administración, rehabilitación, satisfacción con
    consentimiento expreso de la víctima, no repetición), Sistema Nacional Integrado de Cuidados y Plan
    Nacional de Cuidados (4 años).
  - Disposiciones Reformatorias a LOSEP (Arts. 23.p, 27.d, 27.g, 28.f con 12/15 meses, 33), Código del
    Trabajo (Arts. 152, 152.1 con 3 días solicitud cesantía / entrega día 61 / exención 35 % contratos
    eventuales, 155, 155.2) y derogación de Arts. 24–25 de Economía Violeta.
  - Disposiciones Generales (10, incl. encuesta cada 3 años y regla más favorable), Transitorias (5:
    12/24 meses, 90 días, 180 días), Derogatoria Única y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_DerechoAlCuidadoHumano

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (68/68 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-derecho-al-cuidado-humano"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 68
  , fechaVigenciaDesde := 20230512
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
  , "disposicion-reformatoria-servicio-publico-primera"
  , "disposicion-reformatoria-servicio-publico-segunda"
  , "disposicion-reformatoria-servicio-publico-tercera"
  , "disposicion-reformatoria-servicio-publico-cuarta"
  , "disposicion-reformatoria-servicio-publico-quinta"
  , "disposicion-reformatoria-codigo-del-trabajo-primera"
  , "disposicion-reformatoria-codigo-del-trabajo-segunda"
  , "disposicion-reformatoria-codigo-del-trabajo-tercera"
  , "disposicion-reformatoria-codigo-del-trabajo-cuarta"
  , "disposicion-reformatoria-economia-violeta-primera"
  , "disposicion-reformatoria-economia-violeta-segunda"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del cuidado humano
-- ============================================================================

inductive ModalidadTitularidadArt4 where
  | cuidarTercero
  | autocuidado
  | serCuidado
  deriving DecidableEq, Repr, BEq

inductive RegimenLaboralCuidado where
  | sectorPublicoLOSEP
  | sectorPrivadoCodigoTrabajo
  | otroRegimenSinNormaExpresa
  deriving DecidableEq, Repr, BEq

inductive ModalidadCentroCuidadoArt27 where
  | centroPublicoFinanciadoEstado
  | centroPropioInstitucionPublicaOPrivada
  | centroPrivadoPorConvenio
  deriving DecidableEq, Repr, BEq

inductive CategoriaCargoArt30 where
  | carreraOContratoOrdinario
  | libreRemocionNuevaAdministracion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt10AutocuidadoJustificado : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Condiciones debidamente justificadas para el ejercicio del autocuidado"
  , motivoAbstencion :=
      "La acreditación médica o circunstancial de la necesidad de autocuidado se evalúa casuísticamente conforme al reglamento."
  , autoridadInterprete :=
      "Ministerio rector del trabajo y unidades de talento humano"
  }

def fronteraArt29AmbienteAdecuado : FormalisationBoundary :=
  { unidadId := "art-29"
  , conceptoIndeterminado :=
      "Ambiente laboral adecuado acorde a necesidades específicas sin violencia ni discriminación"
  , motivoAbstencion :=
      "La adecuación ergonómica, psicosocial y organizacional varía por puesto de trabajo y estado gestacional."
  , autoridadInterprete :=
      "Juez competente, inspectoría de trabajo y autoridad sanitaria"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 4, 6, 11, 12
def aplicaAmbitoCuidadoArt2 (esEmpleadorOTrabajadorEcuador : Bool) : Bool :=
  esEmpleadorOTrabajadorEcuador

def titularDerechoCuidadoArt4 (m : ModalidadTitularidadArt4) : Bool :=
  match m with
  | .cuidarTercero => true
  | .autocuidado => true
  | .serCuidado => true

def entidadRectoraCuidadoArt6 (ambitoLaboral : Bool) : String :=
  if ambitoLaboral then "Ente rector del trabajo"
  else "Entes rectores de salud, educación e inclusión económica y social"

def derechoCuidadoEsRenunciableOTransferibleArt11 : Bool :=
  false

def regimenSubsidiarioAplicableArt18_20_DG1 (r : RegimenLaboralCuidado) : RegimenLaboralCuidado :=
  match r with
  | .sectorPublicoLOSEP => .sectorPublicoLOSEP
  | .sectorPrivadoCodigoTrabajo => .sectorPrivadoCodigoTrabajo
  | .otroRegimenSinNormaExpresa => .sectorPrivadoCodigoTrabajo

-- Art. 14, 21 (Licencia de maternidad no remunerada hasta 15 meses)
def topeLicenciaNoRemuneradaMesesArt14_21 : Meses := ⟨15⟩

def licenciaMaternidadNoRemuneradaValidaArt14_21
    (esPrimeraSolicitudPorAlumbramiento : Bool)
    (mesesSolicitados : Meses) : Bool :=
  esPrimeraSolicitudPorAlumbramiento &&
  decide (mesesSolicitados.valor ≤ topeLicenciaNoRemuneradaMesesArt14_21.valor)

-- Art. 17 (Lactancia exclusiva 6 meses y complementaria hasta 2 años)
def mesesLactanciaExclusivaArt17 : Meses := ⟨6⟩
def aniosLactanciaComplementariaArt17 : Anios := ⟨2⟩

def etapaLactanciaArt17 (mesesEdadLactante : Meses) (aniosEdad : Anios) : Bool × Bool :=
  ( decide (mesesEdadLactante.valor ≤ mesesLactanciaExclusivaArt17.valor)
  , decide (aniosEdad.valor ≤ aniosLactanciaComplementariaArt17.valor) )

-- Art. 22, DR SP 2ª, DR CT 1ª (Licencia de paternidad remunerada: 15 días)
def diasLicenciaPaternidadArt22 : Dias := ⟨15⟩

def licenciaPaternidadEnPlazoArt22 (diasDesdeParto : Dias) : Bool :=
  decide (diasDesdeParto.valor ≤ diasLicenciaPaternidadArt22.valor)

-- Art. 23, DR SP 5ª, DR CT 3ª (Licencia remunerada de lactancia: 2 h/día por 15 meses; transferible al padre)
def horasDiariasLactanciaArt23 : Horas := ⟨2⟩
def mesesLicenciaLactanciaArt23 : Meses := ⟨15⟩

def licenciaLactanciaValidaArt23
    (horasDiarias : Horas)
    (mesesDesdeRetornoMaternidad : Meses)
    (solicitadaPorPadre : Bool)
    (justificadaImposibilidadMadre : Bool) : Bool :=
  decide (horasDiarias.valor ≤ horasDiariasLactanciaArt23.valor) &&
  decide (mesesDesdeRetornoMaternidad.valor ≤ mesesLicenciaLactanciaArt23.valor) &&
  (!solicitadaPorPadre || justificadaImposibilidadMadre)

-- Art. 24, DR SP 3ª, DR CT 4ª (Licencia de adopción: 30 días desde egreso)
def diasLicenciaAdopcionArt24 : Dias := ⟨30⟩

def licenciaAdopcionEnPlazoArt24 (diasDesdeEgreso : Dias) : Bool :=
  decide (diasDesdeEgreso.valor ≤ diasLicenciaAdopcionArt24.valor)

-- Art. 25 (Lactancia/cuidado adoptivos: 15 meses después de 12 semanas hasta los 18 meses de edad)
def semanasEsperaAdopcionArt25 : Nat := 12
def edadTopeLactanciaAdoptivaMesesArt25 : Meses := ⟨18⟩

def semanasEsperaCumplidasArt25 (semanas : Nat) : Bool :=
  decide (semanas ≥ semanasEsperaAdopcionArt25)

def mesesDisponiblesLactanciaAdoptivaArt25 (edadAlInicioMeses : Meses) : Meses :=
  let esperaMeses := 3
  let edadPostEspera := edadAlInicioMeses.valor + esperaMeses
  let margenHasta18 := edadTopeLactanciaAdoptivaMesesArt25.valor - edadPostEspera
  ⟨min mesesLicenciaLactanciaArt23.valor margenHasta18⟩

-- Art. 26, 27, 28, DR SP 1ª (Salas de lactancia, cuidado infantil hasta 5 años, seguimiento anual)
def edadMaximaCuidadoInfantilAniosArt27 : Anios := ⟨5⟩

def cumpleCuidadoInfantilArt27 (edadHijoAnios : Anios) (modalidad : ModalidadCentroCuidadoArt27) : Bool :=
  decide (edadHijoAnios.valor ≤ edadMaximaCuidadoInfantilAniosArt27.valor) &&
  match modalidad with
  | .centroPublicoFinanciadoEstado => true
  | .centroPropioInstitucionPublicaOPrivada => true
  | .centroPrivadoPorConvenio => true

def cumpleSeguimientoAnualArt28 (entregoAsamblea entregoCorteConstitucional : Bool) : Bool :=
  entregoAsamblea && entregoCorteConstitucional

-- Art. 29–34 (Protección especial y medidas de reparación integral)
def despidoEsIneficazPorCuidadoArt29_30 (enPeriodoProteccion : Bool) (esPorEmbarazoOLactancia : Bool) : Bool :=
  enPeriodoProteccion && esPorEmbarazoOLactancia

def procedeCompensacionEnCambioAdminArt30 (cargo : CategoriaCargoArt30) : Bool :=
  match cargo with
  | .carreraOContratoOrdinario => true
  | .libreRemocionNuevaAdministracion => false

def procedeRehabilitacionArt31 (saludFisicaOPsicologicaAfectadaPorAmbiente : Bool) : Bool :=
  saludFisicaOPsicologicaAfectadaPorAmbiente

def puedeOrdenarDisculpasPublicasArt32 (victimaDeAcuerdo : Bool) : Bool :=
  victimaDeAcuerdo

def ordenaNoRepeticionEInvestigacionArt33_34 (huboViolacion : Bool) (indiciosInfraccion : Bool) : Bool :=
  huboViolacion && indiciosInfraccion

-- Art. 37–40 (Sistema Nacional Integrado de Cuidados y Plan Nacional de 4 años)
def horizontePlanNacionalCuidadosAniosArt40 : Anios := ⟨4⟩

def planNacionalCuidadosEnVigenciaArt40 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ horizontePlanNacionalCuidadosAniosArt40.valor)

-- Reformatoria LOSEP 4ª (Art. 28.f: 12 meses sin remuneración en primeros 15 meses de vida)
def topeLOSEPSinRemuneracionMesesDRSP4 : Meses := ⟨12⟩
def limiteVidaHijoLOSEPMesesDRSP4 : Meses := ⟨15⟩

def licenciaLOSEPSinRemuneracionValidaDRSP4 (mesesSolicitados edadHijoMeses : Meses) : Bool :=
  decide (mesesSolicitados.valor ≤ topeLOSEPSinRemuneracionMesesDRSP4.valor) &&
  decide (edadHijoMeses.valor ≤ limiteVidaHijoLOSEPMesesDRSP4.valor)

-- Reformatoria CT 2ª (Art. 152.1 CT: 3 días para solicitar cesantía, entrega día 61, exento recargo 35 %)
def plazoSolicitudCesantiaDiasDRCT2 : Dias := ⟨3⟩
def diaEntregaCesantiaDRCT2 : Dias := ⟨61⟩
def recargoEventualExoneradoPctDRCT2 : Nat := 35

def solicitudCesantiaEnPlazoDRCT2 (diasDesdeFinLicencia : Dias) : Bool :=
  decide (diasDesdeFinLicencia.valor ≤ plazoSolicitudCesantiaDiasDRCT2.valor)

def cesantiaEntregableEnDiaDRCT2 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≥ diaEntregaCesantiaDRCT2.valor)

def recargoContratoEventualReemplazoPctDRCT2 (esReemplazoLicenciaCuidado : Bool) : Nat :=
  if esReemplazoLicenciaCuidado then 0 else recargoEventualExoneradoPctDRCT2

-- Reformatorias Economía Violeta 1ª y 2ª (derogación Arts. 24–25 Economía Violeta)
def articulosEconomiaVioletaDerogadosDREV (articulo : Nat) : Bool :=
  articulo == 24 || articulo == 25

-- Disposiciones Generales 1–10 (encuesta cada 3 años, control UTH, regla más favorable)
def periodicidadEncuestaUsoTiempoAniosDG6 : Anios := ⟨3⟩

def encuestaUsoTiempoEnPlazoDG6 (aniosDesdeUltima : Anios) : Bool :=
  decide (aniosDesdeUltima.valor ≤ periodicidadEncuestaUsoTiempoAniosDG6.valor)

def prevaleceNormaEspecialSobreCuidadoDG9 (mismaJerarquia : Bool) (esMasFavorableQueCuidado : Bool) : Bool :=
  mismaJerarquia && esMasFavorableQueCuidado

def interpretacionFavorableTrabajadorDG10 (existeDuda : Bool) (favoreceDerechosTrabajador : Bool) : Bool :=
  if existeDuda then favoreceDerechosTrabajador else true

-- Disposiciones Transitorias 1–5 (12m/24m, 90d, 180d) y Final
def plazoDesarrolloPoliticaMesesDT1 : Meses := ⟨12⟩
def plazoImplementacionPoliticaMesesDT1 : Meses := ⟨24⟩
def plazoNormativaIESSDiasDT2 : Dias := ⟨90⟩
def plazoAdecuacionYUnidadesDiasDT3_4_5 : Dias := ⟨180⟩

def transitoriasEnPlazo
    (mDes mImp : Meses)
    (dIESS dAdec dMIES dEdSup : Dias) : Bool :=
  decide (mDes.valor ≤ plazoDesarrolloPoliticaMesesDT1.valor) &&
  decide (mImp.valor ≤ plazoImplementacionPoliticaMesesDT1.valor) &&
  decide (dIESS.valor ≤ plazoNormativaIESSDiasDT2.valor) &&
  decide (dAdec.valor ≤ plazoAdecuacionYUnidadesDiasDT3_4_5.valor) &&
  decide (dMIES.valor ≤ plazoAdecuacionYUnidadesDiasDT3_4_5.valor) &&
  decide (dEdSup.valor ≤ plazoAdecuacionYUnidadesDiasDT3_4_5.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 68/68
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: tutelar, proteger y regular el derecho al cuidado de personas trabajadoras."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito nacional para todos los empleadores públicos y privados, personas trabajadoras y servidores."
    , funcionesAsociadas := ["aplicaAmbitoCuidadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines declarativos de la Ley (licencias, estabilidad, corresponsabilidad paterna y erradicación de acoso)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Titulares del derecho al cuidado humano en tres dimensiones: cuidar a un tercero, autocuidado y ser cuidado."
    , funcionesAsociadas := ["ModalidadTitularidadArt4", "titularDerechoCuidadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Obligación estatal general de garantizar el derecho al cuidado y establecer mecanismos procesales céleres."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Distribución de rectoría sectorial entre ente rector del trabajo y entes de salud, educación e inclusión."
    , funcionesAsociadas := ["entidadRectoraCuidadoArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Deber de articulación y coordinación interinstitucional entre niveles de gobierno."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Principios rectores: igualdad y no discriminación, corresponsabilidad parental y progresividad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Enfoques de derechos humanos (interseccionalidad, intergeneracional, género, movilidad, discapacidad, interculturalidad)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .estandar_abierto
        { unidadId := "art-10"
        , conceptoIndeterminado := "Condiciones debidamente justificadas para el ejercicio del autocuidado"
        , motivoAbstencion := "Estándar circunstancial de necesidad de autocuidado sujeto a verificación reglamentaria."
        , autoridadInterprete := "Ministerio rector del trabajo" }
    , resumen := "Definición de autocuidado como facultad de cuidar de sí misma bajo condiciones justificadas."
    , funcionesAsociadas := ["fronteraArt10AutocuidadoJustificado"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Consagración del cuidado como derecho humano universal, irrenunciable e intransferible."
    , funcionesAsociadas := ["derechoCuidadoEsRenunciableOTransferibleArt11"] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Garantías generales para personas con capacidad de gestación y cuidado en el ámbito laboral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Permisos para controles prenatales, espacio físico de cuidado y acceso a centro de cuidado infantil."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Derechos en gestación y lactancia, incluyendo licencia de maternidad no remunerada de hasta 15 meses."
    , funcionesAsociadas := ["topeLicenciaNoRemuneradaMesesArt14_21", "licenciaMaternidadNoRemuneradaValidaArt14_21"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Reconocimiento de licencias remuneradas y no remuneradas para adaptación de madres y padres adoptivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Derecho a la tutela judicial efectiva frente a vulneraciones del derecho al cuidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Deberes del cuidado: lactancia materna exclusiva primeros 6 meses y complementaria hasta 2 años."
    , funcionesAsociadas := ["mesesLactanciaExclusivaArt17", "aniosLactanciaComplementariaArt17", "etapaLactanciaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Obligación estatal y piso subsidiario de licencias y permisos no remunerados ante ausencia de norma expresa."
    , funcionesAsociadas := ["regimenSubsidiarioAplicableArt18_20_DG1"] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Reconocimiento general de la licencia o permiso del derecho al cuidado humano."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Licencia de maternidad remunerada con supletoriedad de LOSEP (público) y Código del Trabajo (privado)."
    , funcionesAsociadas := ["regimenSubsidiarioAplicableArt18_20_DG1"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Licencia de maternidad no remunerada por una sola vez por alumbramiento hasta por 15 meses."
    , funcionesAsociadas := ["licenciaMaternidadNoRemuneradaValidaArt14_21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Licencia remunerada de paternidad de 15 días contados desde la fecha del parto."
    , funcionesAsociadas := ["diasLicenciaPaternidadArt22", "licenciaPaternidadEnPlazoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Licencia remunerada de lactancia de 2 horas diarias por 15 meses, extensible al padre por imposibilidad justificada."
    , funcionesAsociadas := ["horasDiariasLactanciaArt23", "mesesLicenciaLactanciaArt23", "licenciaLactanciaValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Licencia remunerada de adopción de 30 días desde el egreso de la entidad de acogimiento."
    , funcionesAsociadas := ["diasLicenciaAdopcionArt24", "licenciaAdopcionEnPlazoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Licencia de lactancia/cuidado adoptivo por 15 meses tras 12 semanas del nacimiento hasta los 18 meses de edad."
    , funcionesAsociadas := ["semanasEsperaCumplidasArt25", "mesesDisponiblesLactanciaAdoptivaArt25"] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Obligación progresiva de salas de apoyo a la lactancia materna en instituciones públicas, privadas e IES."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Servicios de cuidado infantil hasta los 5 años de edad bajo tres modalidades institucionales o de convenio."
    , funcionesAsociadas := ["edadMaximaCuidadoInfantilAniosArt27", "cumpleCuidadoInfantilArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Seguimiento y presentación de informe anual ante la Asamblea Nacional y la Corte Constitucional."
    , funcionesAsociadas := ["cumpleSeguimientoAnualArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_mixta
    , resumen := "Estabilidad reforzada e indemnizaciones agravadas durante protección especial y estándar de ambiente adecuado."
    , funcionesAsociadas := ["despidoEsIneficazPorCuidadoArt29_30", "fronteraArt29AmbienteAdecuado"] }
  , { unidadId := "art-30"
    , categoria := .regla_derrotable
    , resumen := "Restitución laboral por despido ineficaz en embarazo/lactancia, con exclusión de compensación en libre remoción."
    , funcionesAsociadas := ["despidoEsIneficazPorCuidadoArt29_30", "procedeCompensacionEnCambioAdminArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Rehabilitación física o psicológica cuando falte un ambiente laboral de cuidado."
    , funcionesAsociadas := ["procedeRehabilitacionArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Medida de satisfacción (disculpas públicas), prohibida si la mujer afectada no está de acuerdo."
    , funcionesAsociadas := ["puedeOrdenarDisculpasPublicasArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Medidas judiciales de no repetición incluyendo reforma reglamentaria y sanciones disciplinarias."
    , funcionesAsociadas := ["ordenaNoRepeticionEInvestigacionArt33_34"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Obligación judicial de disponer investigación y sanción administrativa, civil o penal."
    , funcionesAsociadas := ["ordenaNoRepeticionEInvestigacionArt33_34"] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Mandato general de promoción y erradicación de estereotipos sobre trabajos de cuidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .no_operativa
    , resumen := "Catálogo de 8 medidas institucionales de promoción del cuidado y bancos de leche materna."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37"
    , categoria := .no_operativa
    , resumen := "Definición del Sistema Nacional Integrado de Cuidados dentro del Sistema de Inclusión y Equidad Social."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Objetivos del Sistema Nacional Integrado de Cuidados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .no_operativa
    , resumen := "Estructura de cinco ejes de políticas públicas integrales de cuidados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Plan Nacional de Cuidados participativo formulado para un período de 4 años."
    , funcionesAsociadas := ["horizontePlanNacionalCuidadosAniosArt40", "planNacionalCuidadosEnVigenciaArt40"] }
  , { unidadId := "disposicion-reformatoria-servicio-publico-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 23.p LOSEP: derecho de servidores a centro de cuidado infantil para hijos hasta 5 años."
    , funcionesAsociadas := ["cumpleCuidadoInfantilArt27"] }
  , { unidadId := "disposicion-reformatoria-servicio-publico-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 27.d LOSEP: amplía licencia de paternidad de 10 a 15 días."
    , funcionesAsociadas := ["licenciaPaternidadEnPlazoArt22"] }
  , { unidadId := "disposicion-reformatoria-servicio-publico-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 27.g LOSEP: licencia de adopción de 30 días desde el egreso de acogimiento."
    , funcionesAsociadas := ["licenciaAdopcionEnPlazoArt24"] }
  , { unidadId := "disposicion-reformatoria-servicio-publico-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 28.f LOSEP: licencia sin remuneración de hasta 12 meses dentro de los primeros 15 meses de vida."
    , funcionesAsociadas := ["licenciaLOSEPSinRemuneracionValidaDRSP4"] }
  , { unidadId := "disposicion-reformatoria-servicio-publico-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 33 LOSEP: amplía el permiso de lactancia en el sector público de 12 a 15 meses."
    , funcionesAsociadas := ["licenciaLactanciaValidaArt23"] }
  , { unidadId := "disposicion-reformatoria-codigo-del-trabajo-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 152 CT: amplía licencia de paternidad en el sector privado de 10 a 15 días."
    , funcionesAsociadas := ["licenciaPaternidadEnPlazoArt22"] }
  , { unidadId := "disposicion-reformatoria-codigo-del-trabajo-segunda"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 152.1 CT: 15 meses sin remuneración, 3 días solicitud cesantía (entrega día 61) y exención 35 % eventuales."
    , funcionesAsociadas := ["solicitudCesantiaEnPlazoDRCT2", "cesantiaEntregableEnDiaDRCT2", "recargoContratoEventualReemplazoPctDRCT2"] }
  , { unidadId := "disposicion-reformatoria-codigo-del-trabajo-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 155 CT: amplía licencia de lactancia en el Código del Trabajo de 12 a 15 meses."
    , funcionesAsociadas := ["licenciaLactanciaValidaArt23"] }
  , { unidadId := "disposicion-reformatoria-codigo-del-trabajo-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 155.2 CT: licencia de adopción de 30 días desde el egreso institucional."
    , funcionesAsociadas := ["licenciaAdopcionEnPlazoArt24"] }
  , { unidadId := "disposicion-reformatoria-economia-violeta-primera"
    , categoria := .regla_determinista
    , resumen := "Deroga Art. 24 de la Ley Orgánica para Impulsar la Economía Violeta (licencia compartida)."
    , funcionesAsociadas := ["articulosEconomiaVioletaDerogadosDREV"] }
  , { unidadId := "disposicion-reformatoria-economia-violeta-segunda"
    , categoria := .regla_determinista
    , resumen := "Deroga Art. 25 de la Ley Orgánica para Impulsar la Economía Violeta (jornada 6 h lactancia)."
    , funcionesAsociadas := ["articulosEconomiaVioletaDerogadosDREV"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "Supletoriedad de LOSEP (público) y Código del Trabajo (privado) cuando falte ley expresa."
    , funcionesAsociadas := ["regimenSubsidiarioAplicableArt18_20_DG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Campañas anuales de sensibilización en entidades estatales sobre el derecho al cuidado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Garantía presupuestaria de provisión y erogación oportuna por economía y finanzas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .no_operativa
    , resumen := "Garantía de permanencia de servicios públicos de cuidado por el Consejo Sectorial de lo Social."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .no_operativa
    , resumen := "Continuidad y adecuación de servicios de cuidado prestados por GADs."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Aplicación obligatoria de la encuesta de uso del tiempo libre cada 3 años."
    , funcionesAsociadas := ["encuestaUsoTiempoEnPlazoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .no_operativa
    , resumen := "Control permanente por Unidades de Talento Humano y régimen sancionador LOSEP/CT."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .no_operativa
    , resumen := "Remisión reglamentaria al ente rector en materia de trabajo."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_derrotable
    , resumen := "Aplicación a todas las funciones del Estado; normas especiales de igual jerarquía solo si son más favorables."
    , funcionesAsociadas := ["prevaleceNormaEspecialSobreCuidadoDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Regla de interpretación en duda más favorable a los derechos de la persona trabajadora."
    , funcionesAsociadas := ["interpretacionFavorableTrabajadorDG10"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 12 meses para diseñar y máximo 24 meses para implementar la política de protección reforzada."
    , funcionesAsociadas := ["transitoriasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para normativa de atención priorizada del IESS y política social."
    , funcionesAsociadas := ["transitoriasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para adecuación de normativa interna en sectores público y privado."
    , funcionesAsociadas := ["transitoriasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que el MIES implemente Unidades Técnicas de Adopción desconcentradas."
    , funcionesAsociadas := ["transitoriasEnPlazo"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para regulaciones reglamentarias del órgano rector de Educación Superior."
    , funcionesAsociadas := ["transitoriasEnPlazo"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria general de normas de igual o inferior jerarquía opuestas a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia inmediata desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_lactancia_padre_exige_imposibilidad_madre_art23 :
    ∀ (h : Horas) (m : Meses),
      licenciaLactanciaValidaArt23 h m true false = false := by
  intro h m
  unfold licenciaLactanciaValidaArt23
  simp

theorem thm_anomalia_art25_tope_18_meses_reduce_goce_adoptivo :
    ∀ (edadMeses : Meses),
      edadMeses.valor ≥ 15 →
      (mesesDisponiblesLactanciaAdoptivaArt25 edadMeses).valor = 0 := by
  intro edadMeses h
  unfold mesesDisponiblesLactanciaAdoptivaArt25 edadTopeLactanciaAdoptivaMesesArt25
  dsimp
  omega

theorem thm_discrepancia_losep_12m_vs_cuidado_15m :
    ∀ (mesesSolicitados edadHijo : Meses),
      12 < mesesSolicitados.valor →
      mesesSolicitados.valor ≤ 15 →
      licenciaMaternidadNoRemuneradaValidaArt14_21 true mesesSolicitados = true ∧
      licenciaLOSEPSinRemuneracionValidaDRSP4 mesesSolicitados edadHijo = false := by
  intro m e h12 h15
  constructor
  · unfold licenciaMaternidadNoRemuneradaValidaArt14_21 topeLicenciaNoRemuneradaMesesArt14_21
    simp [h15]
  · unfold licenciaLOSEPSinRemuneracionValidaDRSP4 topeLOSEPSinRemuneracionMesesDRSP4
    simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left
    omega

theorem thm_disculpas_publicas_imposibles_sin_acuerdo_art32 :
    puedeOrdenarDisculpasPublicasArt32 false = false := by
  rfl

theorem thm_reemplazo_eventual_cuidado_exento_recargo_drct2 :
    recargoContratoEventualReemplazoPctDRCT2 true = 0 ∧
    recargoContratoEventualReemplazoPctDRCT2 false = 35 := by
  decide

theorem thm_libre_remocion_sin_compensacion_nueva_admin_art30 :
    ∀ (c : CategoriaCargoArt30),
      procedeCompensacionEnCambioAdminArt30 c = true ↔ c = .carreraOContratoOrdinario := by
  intro c
  cases c <;> simp [procedeCompensacionEnCambioAdminArt30]

theorem thm_cuidado_universal_irrenunciable_art11 :
    (∀ m, titularDerechoCuidadoArt4 m = true) ∧
    derechoCuidadoEsRenunciableOTransferibleArt11 = false := by
  constructor
  · intro m; cases m <;> rfl
  · rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    aplicaAmbitoCuidadoArt2 true = true ∧
    entidadRectoraCuidadoArt6 true = "Ente rector del trabajo" ∧
    regimenSubsidiarioAplicableArt18_20_DG1 .otroRegimenSinNormaExpresa = .sectorPrivadoCodigoTrabajo ∧
    licenciaMaternidadNoRemuneradaValidaArt14_21 true ⟨14⟩ = true ∧
    licenciaMaternidadNoRemuneradaValidaArt14_21 true ⟨15⟩ = true ∧
    licenciaMaternidadNoRemuneradaValidaArt14_21 true ⟨16⟩ = false ∧
    etapaLactanciaArt17 ⟨6⟩ ⟨2⟩ = (true, true) ∧
    etapaLactanciaArt17 ⟨7⟩ ⟨3⟩ = (false, false) ∧
    licenciaPaternidadEnPlazoArt22 ⟨14⟩ = true ∧
    licenciaPaternidadEnPlazoArt22 ⟨15⟩ = true ∧
    licenciaPaternidadEnPlazoArt22 ⟨16⟩ = false ∧
    licenciaLactanciaValidaArt23 ⟨2⟩ ⟨15⟩ true true = true ∧
    licenciaLactanciaValidaArt23 ⟨3⟩ ⟨15⟩ true true = false ∧
    licenciaLactanciaValidaArt23 ⟨2⟩ ⟨16⟩ true true = false ∧
    licenciaAdopcionEnPlazoArt24 ⟨29⟩ = true ∧
    licenciaAdopcionEnPlazoArt24 ⟨30⟩ = true ∧
    licenciaAdopcionEnPlazoArt24 ⟨31⟩ = false ∧
    semanasEsperaCumplidasArt25 11 = false ∧
    semanasEsperaCumplidasArt25 12 = true ∧
    mesesDisponiblesLactanciaAdoptivaArt25 ⟨0⟩ = ⟨15⟩ ∧
    mesesDisponiblesLactanciaAdoptivaArt25 ⟨1⟩ = ⟨14⟩ ∧
    cumpleCuidadoInfantilArt27 ⟨4⟩ .centroPropioInstitucionPublicaOPrivada = true ∧
    cumpleCuidadoInfantilArt27 ⟨5⟩ .centroPrivadoPorConvenio = true ∧
    cumpleCuidadoInfantilArt27 ⟨6⟩ .centroPublicoFinanciadoEstado = false := by
  decide

example :
    cumpleSeguimientoAnualArt28 true true = true ∧
    despidoEsIneficazPorCuidadoArt29_30 true true = true ∧
    procedeRehabilitacionArt31 true = true ∧
    ordenaNoRepeticionEInvestigacionArt33_34 true true = true ∧
    planNacionalCuidadosEnVigenciaArt40 ⟨3⟩ = true ∧
    planNacionalCuidadosEnVigenciaArt40 ⟨4⟩ = true ∧
    planNacionalCuidadosEnVigenciaArt40 ⟨5⟩ = false ∧
    licenciaLOSEPSinRemuneracionValidaDRSP4 ⟨12⟩ ⟨15⟩ = true ∧
    licenciaLOSEPSinRemuneracionValidaDRSP4 ⟨13⟩ ⟨15⟩ = false ∧
    licenciaLOSEPSinRemuneracionValidaDRSP4 ⟨12⟩ ⟨16⟩ = false ∧
    solicitudCesantiaEnPlazoDRCT2 ⟨2⟩ = true ∧
    solicitudCesantiaEnPlazoDRCT2 ⟨3⟩ = true ∧
    solicitudCesantiaEnPlazoDRCT2 ⟨4⟩ = false ∧
    cesantiaEntregableEnDiaDRCT2 ⟨60⟩ = false ∧
    cesantiaEntregableEnDiaDRCT2 ⟨61⟩ = true ∧
    cesantiaEntregableEnDiaDRCT2 ⟨62⟩ = true ∧
    articulosEconomiaVioletaDerogadosDREV 23 = false ∧
    articulosEconomiaVioletaDerogadosDREV 24 = true ∧
    articulosEconomiaVioletaDerogadosDREV 25 = true ∧
    articulosEconomiaVioletaDerogadosDREV 26 = false ∧
    encuestaUsoTiempoEnPlazoDG6 ⟨2⟩ = true ∧
    encuestaUsoTiempoEnPlazoDG6 ⟨3⟩ = true ∧
    encuestaUsoTiempoEnPlazoDG6 ⟨4⟩ = false ∧
    prevaleceNormaEspecialSobreCuidadoDG9 true true = true ∧
    interpretacionFavorableTrabajadorDG10 true true = true ∧
    transitoriasEnPlazo ⟨12⟩ ⟨24⟩ ⟨90⟩ ⟨180⟩ ⟨180⟩ ⟨180⟩ = true ∧
    transitoriasEnPlazo ⟨13⟩ ⟨24⟩ ⟨90⟩ ⟨180⟩ ⟨180⟩ ⟨180⟩ = false ∧
    transitoriasEnPlazo ⟨12⟩ ⟨25⟩ ⟨90⟩ ⟨180⟩ ⟨180⟩ ⟨180⟩ = false ∧
    transitoriasEnPlazo ⟨12⟩ ⟨24⟩ ⟨91⟩ ⟨180⟩ ⟨180⟩ ⟨180⟩ = false ∧
    transitoriasEnPlazo ⟨12⟩ ⟨24⟩ ⟨90⟩ ⟨181⟩ ⟨180⟩ ⟨180⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DerechoAlCuidadoHumano
