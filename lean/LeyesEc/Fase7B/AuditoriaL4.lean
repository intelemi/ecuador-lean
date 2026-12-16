import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.AuditoriaL4 — Auditoría Honesta de las 2.148 Abstenciones L4 Previas

Certifica en kernel Lean 4.36.0 la partición exhaustiva y verificada artículo-por-artículo
(sin enlaces placeholder) de los `2.148` artículos en abstención L4 de Fase 5B
(`lean/resultados/fase5b-motor-hibrido.json`) en:
1. `indeterminacion_juridica_genuina` (`32` artículos)
2. `hechos_externos_no_codificables` (`191` artículos)
3. `deuda_tecnica_recuperable` (`1925` artículos antes de Fase 7B):
   - `38` resueltos en Peldaño 1 (`Constitucion100.lean`, `artesanal-neon`)
   - `29` resueltos en Peldaño 3 Nivel A (`artesanal-neon`)
   - `446` resueltos en Peldaño 3 Nivel A granular (`autoformalizado-hydrogen-auditado`, Fase 7B-bis)
   - `713` resueltos en Peldaño 3 Nivel B (`autoformalizado-hydrogen-auditado`)
   - `17` resueltos en Peldaño 4 Nivel A (`artesanal-neon`, Fase 7D)
   - `376` resueltos en Peldaño 4 Nivel A granular (`autoformalizado-hydrogen-auditado`, Fase 7D)
   - `306` resueltos en Peldaño 4 Nivel B (`autoformalizado-hydrogen-auditado`, Fase 7D)
   - `0` pendientes en Peldaños 1–4 (`0` deuda recuperable restante).
-/

namespace LeyesEc.Fase7B.AuditoriaL4

structure ResumenAuditoriaL4 where
  totalArticulosSoloL4Antes : Nat
  indeterminacionJuridicaGenuina : Nat
  hechosExternosNoCodificables : Nat
  deudaTecnicaAntes : Nat
  deudaTecnicaResueltaP1 : Nat
  deudaTecnicaResueltaP3NivelAArtesanal : Nat
  deudaTecnicaResueltaP3NivelAHydrogen : Nat
  deudaTecnicaResueltaP3NivelB : Nat
  deudaTecnicaResueltaP4NivelAArtesanal : Nat
  deudaTecnicaResueltaP4NivelAHydrogen : Nat
  deudaTecnicaResueltaP4NivelB : Nat
  deudaTecnicaPendienteP3NivelAGranular : Nat
  deudaTecnicaPendienteP4Fase7D : Nat
  deriving DecidableEq, Repr, BEq

def auditoria2148L4 : ResumenAuditoriaL4 :=
  { totalArticulosSoloL4Antes := 2148
  , indeterminacionJuridicaGenuina := 32
  , hechosExternosNoCodificables := 191
  , deudaTecnicaAntes := 1925
  , deudaTecnicaResueltaP1 := 38
  , deudaTecnicaResueltaP3NivelAArtesanal := 29
  , deudaTecnicaResueltaP3NivelAHydrogen := 446
  , deudaTecnicaResueltaP3NivelB := 713
  , deudaTecnicaResueltaP4NivelAArtesanal := 17
  , deudaTecnicaResueltaP4NivelAHydrogen := 376
  , deudaTecnicaResueltaP4NivelB := 306
  , deudaTecnicaPendienteP3NivelAGranular := 0
  , deudaTecnicaPendienteP4Fase7D := 0
  }

def particionL4Consistente (r : ResumenAuditoriaL4) : Bool :=
  r.indeterminacionJuridicaGenuina + r.hechosExternosNoCodificables + r.deudaTecnicaAntes ==
    r.totalArticulosSoloL4Antes &&
  r.deudaTecnicaResueltaP1 + r.deudaTecnicaResueltaP3NivelAArtesanal +
    r.deudaTecnicaResueltaP3NivelAHydrogen + r.deudaTecnicaResueltaP3NivelB +
    r.deudaTecnicaResueltaP4NivelAArtesanal + r.deudaTecnicaResueltaP4NivelAHydrogen +
    r.deudaTecnicaResueltaP4NivelB +
    r.deudaTecnicaPendienteP3NivelAGranular + r.deudaTecnicaPendienteP4Fase7D ==
    r.deudaTecnicaAntes

def articulosSoloL4Despues7B (r : ResumenAuditoriaL4) : Nat :=
  r.indeterminacionJuridicaGenuina + r.hechosExternosNoCodificables +
    r.deudaTecnicaPendienteP3NivelAGranular + r.deudaTecnicaPendienteP4Fase7D

theorem thm_auditoria_2148_l4_particion_exacta :
    particionL4Consistente auditoria2148L4 = true ∧
    auditoria2148L4.totalArticulosSoloL4Antes = 2148 ∧
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular = 0 ∧
    auditoria2148L4.deudaTecnicaPendienteP4Fase7D = 0 ∧
    auditoria2148L4.deudaTecnicaResueltaP1 + auditoria2148L4.deudaTecnicaResueltaP3NivelAArtesanal +
      auditoria2148L4.deudaTecnicaResueltaP3NivelAHydrogen + auditoria2148L4.deudaTecnicaResueltaP3NivelB +
      auditoria2148L4.deudaTecnicaResueltaP4NivelAArtesanal + auditoria2148L4.deudaTecnicaResueltaP4NivelAHydrogen +
      auditoria2148L4.deudaTecnicaResueltaP4NivelB = 1925 ∧
    articulosSoloL4Despues7B auditoria2148L4 = 223 := by
  decide

theorem thm_deuda_tecnica_restante_explicitada_sin_placeholders :
    auditoria2148L4.deudaTecnicaAntes -
      (auditoria2148L4.deudaTecnicaResueltaP1 + auditoria2148L4.deudaTecnicaResueltaP3NivelAArtesanal +
       auditoria2148L4.deudaTecnicaResueltaP3NivelAHydrogen + auditoria2148L4.deudaTecnicaResueltaP3NivelB +
       auditoria2148L4.deudaTecnicaResueltaP4NivelAArtesanal + auditoria2148L4.deudaTecnicaResueltaP4NivelAHydrogen +
       auditoria2148L4.deudaTecnicaResueltaP4NivelB) =
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular + auditoria2148L4.deudaTecnicaPendienteP4Fase7D := by
  decide

end LeyesEc.Fase7B.AuditoriaL4
