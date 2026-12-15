-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A1.Comf

open LeyesEc.Ejecutable

def slugComf : String := "codigo-organico-monetario-y-financiero"

/-- Sectores del Sistema Financiero Nacional (art. 160 COMF, vigente). -/
inductive SectorFinanciero where
  | publico
  | privado
  | popularSolidario
  deriving Repr, DecidableEq, BEq

/-- Entidades financieras por sector (arts. 161, 162 y 163 COMF, vigentes),
    distinguiendo servicios auxiliares privados (art. 162.3) y SFPS (art. 163.4) (P1-06). -/
inductive TipoEntidadFinanciera where
  | bancoPublico
  | corporacionPublica
  | bancoPrivado
  | entidadServiciosFinancierosPrivado
  | entidadServiciosAuxiliaresPrivado
  | entidadFintechPrivado
  | sociedadDepositosPagosElectronico
  | cooperativaAhorroCredito
  | cajaCentral
  | entidadAsociativaSolidaria
  | cajaBancoComunal
  | cajaAhorro
  | entidadServiciosAuxiliaresSfps
  | asociacionMutualistaVivienda
  deriving Repr, DecidableEq, BEq

def sectorDeEntidad : TipoEntidadFinanciera → SectorFinanciero
  | .bancoPublico => .publico
  | .corporacionPublica => .publico
  | .bancoPrivado => .privado
  | .entidadServiciosFinancierosPrivado => .privado
  | .entidadServiciosAuxiliaresPrivado => .privado
  | .entidadFintechPrivado => .privado
  | .sociedadDepositosPagosElectronico => .privado
  | .cooperativaAhorroCredito => .popularSolidario
  | .cajaCentral => .popularSolidario
  | .entidadAsociativaSolidaria => .popularSolidario
  | .cajaBancoComunal => .popularSolidario
  | .cajaAhorro => .popularSolidario
  | .entidadServiciosAuxiliaresSfps => .popularSolidario
  | .asociacionMutualistaVivienda => .popularSolidario

/-- Regímenes de pago de siniestro de seguros (COMF Libro III art. 42, vigente, P1-07):
    - Ordinario completo sin objeción: 30 días desde reclamación (base de CQ02).
    - Objeción motivada con allanamiento: pago inmediato (0 días tras allanamiento).
    - Resolución administrativa SCVS: 10 días desde notificación.
    - Pólizas de fiel cumplimiento y buen uso de anticipo (LOSNCP): 10 días desde pedido escrito. -/
inductive RegimenSeguroCOMF where
  | ordinarioSinObjecion (documentosCompletos : Bool)
  | objecionConAllanamiento
  | ordenadoPorSupercias
  | polizaEspecialContratacionPublica (pedidoEscrito : Bool)
  deriving Repr, DecidableEq, BEq

def plazoPagoSeguroCOMFDias : Nat := 30
def plazoDirimirSuperciasDias : Nat := 30
def plazoPagoOrdenadoSuperciasDias : Nat := 10
def plazoPolizaEspecialLosncpDias : Nat := 10

def pagoSeguroCumpleCOMF (r : RegimenSeguroCOMF) (diasTranscurridos : Nat) : Option Bool :=
  match r with
  | .ordinarioSinObjecion false => none
  | .ordinarioSinObjecion true => some (diasTranscurridos ≤ plazoPagoSeguroCOMFDias)
  | .objecionConAllanamiento => some (diasTranscurridos == 0)
  | .ordenadoPorSupercias => some (diasTranscurridos ≤ plazoPagoOrdenadoSuperciasDias)
  | .polizaEspecialContratacionPublica false => none
  | .polizaEspecialContratacionPublica true => some (diasTranscurridos ≤ plazoPolizaEspecialLosncpDias)

inductive GravedadInfraccion where
  | muyGrave
  | grave
  | leve
  deriving Repr, DecidableEq, BEq

inductive SegmentoEntidad where
  | publicaPrivadaOSfpsSeg1
  | sfpsOtrosSegmentos
  deriving Repr, DecidableEq, BEq

/-- Límites de operaciones activas y contingentes por sujeto de crédito (art. 210 COMF, vigente).
    - P0-03: la excepción de títulos del Estado y BCE aplica SOLO al inciso precedente (200 % PD),
      manteniendo siempre el control del 10 % / 20 % del patrimonio técnico.
    - P1-08: exige segmento cubierto (pública/privada/SFPS seg. 1; otros segmentos remiten a Junta),
      garantía adecuada o bancaria solvente, y respeta límite menor por perfil de riesgo. -/
structure CasoCreditoCOMF where
  segmento : SegmentoEntidad := .publicaPrivadaOSfpsSeg1
  montoCentavos : Nat
  ptCentavos : Nat
  pdCentavos : Nat
  garantiaCentavos : Nat := 0
  garantiaAdecuadaOBancariaSolvente : Bool := false
  esTituloEstadoBCE : Bool := false
  limiteMenorPorRiesgoPB : Option Nat := none
  deriving Repr, DecidableEq, BEq

def limitePatrimonioTecnico (patrimonioTecnicoCentavos : Nat) (conGarantiaAdecuada : Bool) : Nat :=
  (patrimonioTecnicoCentavos * (if conGarantiaAdecuada then 2000 else 1000)) / 10000

def cumpleLimiteCreditoCOMF (c : CasoCreditoCOMF) : Option Bool :=
  match c.segmento with
  | .sfpsOtrosSegmentos => none
  | .publicaPrivadaOSfpsSeg1 =>
      let limPT10 := (c.ptCentavos * 1000) / 10000
      let limPT20 := (c.ptCentavos * 2000) / 10000
      let okPT :=
        (c.montoCentavos ≤ limPT10) ||
        (c.garantiaAdecuadaOBancariaSolvente &&
         (c.montoCentavos ≤ limPT20) &&
         (c.garantiaCentavos ≥ c.montoCentavos - limPT10))
      let okRiesgo :=
        match c.limiteMenorPorRiesgoPB with
        | none => true
        | some limPB => c.montoCentavos * 10000 ≤ c.ptCentavos * limPB
      let limPD200 := c.pdCentavos * 2
      let okPD :=
        (c.montoCentavos ≤ limPD200) ||
        (c.garantiaAdecuadaOBancariaSolvente &&
         (c.garantiaCentavos * 100 ≥ (c.montoCentavos - limPD200) * 120))
      some (okPT && okRiesgo && (c.esTituloEstadoBCE || okPD))

/-- Escala de sanciones financieras (arts. 260 y 264 COMF, vigentes). -/
def techoMultaCOMF (g : GravedadInfraccion) (activosCentavos : Nat) : Nat :=
  match g with
  | .muyGrave => activosCentavos / 10000
  | .grave => (activosCentavos * 5) / 100000
  | .leve => activosCentavos / 100000

def pisoMultaCOMF (seg : SegmentoEntidad) (sbuCentavos : Nat) : Nat :=
  match seg with
  | .publicaPrivadaOSfpsSeg1 => sbuCentavos * 30
  | .sfpsOtrosSegmentos => sbuCentavos

def rangoMultaCOMFValido (g : GravedadInfraccion) (seg : SegmentoEntidad)
    (activosCentavos sbuCentavos : Nat) : Bool :=
  pisoMultaCOMF seg sbuCentavos ≤ techoMultaCOMF g activosCentavos

theorem comf_sectores_exhaustivos (s : SectorFinanciero) :
    ∃ e : TipoEntidadFinanciera, sectorDeEntidad e = s := by
  cases s
  · exact ⟨.bancoPublico, rfl⟩
  · exact ⟨.bancoPrivado, rfl⟩
  · exact ⟨.cooperativaAhorroCredito, rfl⟩

theorem comf_auxiliares_sfps_y_privado_distintos :
    sectorDeEntidad .entidadServiciosAuxiliaresPrivado = .privado ∧
    sectorDeEntidad .entidadServiciosAuxiliaresSfps = .popularSolidario := by
  decide +kernel

theorem comf_cq02_asimetria_testigo :
    pagoSeguroCumpleCOMF (.ordinarioSinObjecion true) 30 = some true ∧
    pagoSeguroCumpleCOMF (.ordinarioSinObjecion true) 35 = some false ∧
    pagoSeguroCumpleCOMF (.polizaEspecialContratacionPublica true) 10 = some true ∧
    pagoSeguroCumpleCOMF (.polizaEspecialContratacionPublica true) 11 = some false := by
  decide +kernel

theorem comf_titulo_bce_no_exime_limite_pt :
    cumpleLimiteCreditoCOMF
      { montoCentavos := 210, ptCentavos := 1000, pdCentavos := 1000,
        garantiaCentavos := 0, esTituloEstadoBCE := true } = some false := by
  decide +kernel

theorem comf_garantia_amplia_limite_pt (pt : Nat) :
    limitePatrimonioTecnico pt false ≤ limitePatrimonioTecnico pt true := by
  unfold limitePatrimonioTecnico
  simp
  omega

/-- Nueva anomalía formal EA01 (art. 264 COMF): para entidades públicas, privadas o SFPS
    segmento 1 con activos inferiores a `3.000.000 × SBU` (USD 1.380 millones con SBU = USD 460),
    el techo legal de multa leve (0,001 % de activos) es estrictamente inferior al piso mínimo
    de 30 SBU, dejando el intervalo sancionatorio vacío. -/
theorem comf_ea01_umbral_vacio_leve (activos sbu : Nat) (h : activos < 3000000 * sbu) :
    rangoMultaCOMFValido .leve .publicaPrivadaOSfpsSeg1 activos sbu = false := by
  unfold rangoMultaCOMFValido pisoMultaCOMF techoMultaCOMF
  simp
  omega

theorem comf_ea01_testigo_100m_todos_niveles :
    rangoMultaCOMFValido .muyGrave .publicaPrivadaOSfpsSeg1 10000000000 46000 = false ∧
    rangoMultaCOMFValido .grave .publicaPrivadaOSfpsSeg1 10000000000 46000 = false ∧
    rangoMultaCOMFValido .leve .publicaPrivadaOSfpsSeg1 10000000000 46000 = false := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Comf
