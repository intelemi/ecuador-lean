import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOTAIP

Formalización artesanal profunda de la LOTAIP (2023): autómata de plazo de respuesta 10+5 días (Art. 34), gestión oficiosa DPE en 30 días (Art. 41), límites de reserva prohibiendo ocultar violaciones DDHH (Arts. 17–18) y transparencia activa 0-PII (Art. 19).

- Norma: **Ley Orgánica de Transparencia y Acceso a la Información Pública (LOTAIP)** (`ley-organica-de-transparencia-y-acceso-a-la-informacion-publica`, `65/65` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

namespace LeyesEc.Fase7B.NivelA.LOTAIP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 65
  , fechaVigenciaDesde := 20230207
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica" ]

/-- Art. 34 LOTAIP: toda solicitud de acceso debe responderse en `10` días, prorrogables por
    `5` días adicionales por causas debidamente justificadas e informadas (máximo `15` días). -/
def plazoRespuestaBaseArt34 : Dias := ⟨10⟩
def prorrogaJustificadaArt34 : Dias := ⟨5⟩

def limiteRespuestaSolicitudArt34 (prorrogaJustificadaInformada : Bool) : Dias :=
  if prorrogaJustificadaInformada then
    ⟨plazoRespuestaBaseArt34.valor + prorrogaJustificadaArt34.valor⟩
  else
    plazoRespuestaBaseArt34

def evaluarRespuestaLOTAIPArt34 (diasTranscurridos : Dias)
    (prorrogaJustificadaInformada suspendido : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos ⟨0⟩ (limiteRespuestaSolicitudArt34 prorrogaJustificadaInformada) suspendido

/-- Art. 41 LOTAIP: petición de gestión oficiosa ante la Defensoría del Pueblo dentro de
    `30` días desde el vencimiento del plazo de contestación. -/
def plazoGestionOficiosaDPEArt41 : Dias := ⟨30⟩

def peticionGestionOficiosaEnPlazoArt41 (diasDesdeVencimiento : Dias) : Bool :=
  decide (diasDesdeVencimiento.valor ≤ plazoGestionOficiosaDPEArt41.valor)

/-- Arts. 17 y 18 LOTAIP: reserva únicamente por resolución motivada y jamás sobre violaciones
    de derechos humanos; expiración o extinción de causas obliga a desclasificación pública. -/
def reservaInformacionValidaArt17_18 (tieneResolucionMotivada esViolacionDDHH causaExtinguida plazoExpirado : Bool) : Bool :=
  tieneResolucionMotivada && !esViolacionDDHH && !causaExtinguida && !plazoExpirado

/-- Art. 19 LOTAIP + LOPDP: la publicación de transparencia activa en portal web debe garantizar
    acceso público gratuito y `0` filtración de datos personales sensibles/PII no autorizados. -/
def publicacionTransparenciaActivaValidaArt19 (enPortalPublico formatoAccesible contienePIISensible : Bool) : Bool :=
  enPortalPublico && formatoAccesible && !contienePIISensible

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE)" }, resumen := "Estándar abierto en Capítulo I GENERALIDADES.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo II DERECHOS, GARANTÍAS Y SUJETOS OBLIGADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo II DERECHOS, GARANTÍAS Y SUJETOS OBLIGADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo II DERECHOS, GARANTÍAS Y SUJETOS OBLIGADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo II DERECHOS, GARANTÍAS Y SUJETOS OBLIGADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo II DERECHOS, GARANTÍAS Y SUJETOS OBLIGADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DEL ÓRGANO RECTOR).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DEL ÓRGANO RECTOR).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV > Sección I RÉGIMEN DE EXCEPCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV > Sección I RÉGIMEN DE EXCEPCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV > Sección I RÉGIMEN DE EXCEPCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo IV > Sección II CLASIFICACIÓN Y DESCLASIFICACIÓN DE LA INFORMACIÓN RESERVADA).", funcionesAsociadas := ["reservaInformacionValidaArt17_18"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo IV > Sección II CLASIFICACIÓN Y DESCLASIFICACIÓN DE LA INFORMACIÓN RESERVADA).", funcionesAsociadas := ["reservaInformacionValidaArt17_18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección I OBLIGACIÓN DE PUBLICAR INFORMACIÓN).", funcionesAsociadas := ["publicacionTransparenciaActivaValidaArt19"] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección II OBLIGACIONES ESPECÍFICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección III CALIDAD DE LA INFORMACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .estandar_abierto { unidadId := "art-33", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE)" }, resumen := "Estándar abierto en Capítulo VI TRANSPARENCIA PASIVA.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := ["prorrogaJustificadaArt34", "limiteRespuestaSolicitudArt34", "evaluarRespuestaLOTAIPArt34"] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := ["plazoGestionOficiosaDPEArt41", "peticionGestionOficiosaEnPlazoArt41"] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Unidad no operativa (inconstitucional; Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición final).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_lotaip_plazo_maximo_15_dias :
    ∀ (p : Bool), (limiteRespuestaSolicitudArt34 p).valor ≤ 15 := by
  intro p; cases p <;> decide

theorem thm_lotaip_ddhh_nunca_reservable :
    ∀ (m e x : Bool), reservaInformacionValidaArt17_18 m true e x = false := by
  intro m e x; cases m <;> cases e <;> cases x <;> rfl

theorem thm_lotaip_transparencia_activa_prohibe_pii :
    ∀ (pub acc : Bool), publicacionTransparenciaActivaValidaArt19 pub acc true = false := by
  intro pub acc; cases pub <;> cases acc <;> rfl

theorem thm_lotaip_sin_resolucion_no_hay_reserva :
    ∀ (ddhh e x : Bool), reservaInformacionValidaArt17_18 false ddhh e x = false := by
  intro ddhh e x; rfl

example :
    limiteRespuestaSolicitudArt34 false = ⟨10⟩ ∧
    limiteRespuestaSolicitudArt34 true = ⟨15⟩ ∧
    evaluarRespuestaLOTAIPArt34 ⟨10⟩ false false = .enTermino ∧
    evaluarRespuestaLOTAIPArt34 ⟨11⟩ false false = .vencidoExtemporaneo ∧
    evaluarRespuestaLOTAIPArt34 ⟨15⟩ true false = .enTermino ∧
    evaluarRespuestaLOTAIPArt34 ⟨16⟩ true false = .vencidoExtemporaneo ∧
    peticionGestionOficiosaEnPlazoArt41 ⟨30⟩ = true ∧
    peticionGestionOficiosaEnPlazoArt41 ⟨31⟩ = false ∧
    reservaInformacionValidaArt17_18 true false false false = true ∧
    publicacionTransparenciaActivaValidaArt19 true true false = true := by
  decide

end LeyesEc.Fase7B.NivelA.LOTAIP
