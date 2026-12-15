-- Generado por scripts/generar_lean_fase6_auditoria_ro.py desde corpus/, reglamentos/ y auditoria-ro-187.json (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos16: 34ce49d414f0). No editar a mano.

import LeyesEc.Fase6.Base6

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Fase6

/-- Tabla formal completa de contraste oficial para los 187 hallazgos acumulados (`R01`–`RR6_04`),
    ordenada canónicamente por identificador. -/
def registrosAuditoriaRO187 : List RegistroContrasteRO6D := [
  { id := "CA01", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 2, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CA02", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 2, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CA03", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 2, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CC01", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CC6_01", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CC6_02", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CC6_03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CC6_04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CD01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CD02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CI01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "CI02", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 833, urlOficialOk := true, sinRastroComercial := true },
  { id := "CI03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CI04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CM6_01", categoria := .verificadoPrimarioRO, nArticulos := 9, nPrimarios := 9, nEstatales := 0, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "CQ01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CQ02", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CQ03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CQ04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CR01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "CR02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CR03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CR04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "CR05", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "D01", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "D02", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD04", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD05", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD06", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD07", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD08", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD09", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD10", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD11", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD12", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD13", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD14", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD15", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD16", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD17", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD18", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD19", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD20", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD21", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD22", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD23", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD24", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD25", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD26", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD27", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD28", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD29", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD30", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD31", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD32", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DD33", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DF6_01", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 1, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DF6_02", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DI01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DR6_01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DR6_02", categoria := .verificadoEstatal, nArticulos := 5, nPrimarios := 1, nEstatales := 4, minScoreMilli := 750, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS05", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS06", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS07", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS08", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS09", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "DS10", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA01", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA02", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 1, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA03", categoria := .requiereRevisionPrimaria, nArticulos := 8, nPrimarios := 7, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA04", categoria := .requiereRevisionPrimaria, nArticulos := 8, nPrimarios := 4, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA05", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA06", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 1, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA07", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA08", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 1, nEstatales := 2, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA09", categoria := .requiereRevisionPrimaria, nArticulos := 10, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA10", categoria := .requiereRevisionPrimaria, nArticulos := 5, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA11", categoria := .requiereRevisionPrimaria, nArticulos := 6, nPrimarios := 1, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA12", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA13", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA14", categoria := .requiereRevisionPrimaria, nArticulos := 5, nPrimarios := 2, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA15", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA16", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "EA17", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET01", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 833, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET02", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET03", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET04", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 750, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET05", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET06", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "ET07", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 750, urlOficialOk := true, sinRastroComercial := true },
  { id := "GA01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "HB01", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "IX01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "IX02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LC01", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD01", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD02", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD03", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD04", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD05", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD06", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD07", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD08", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD09", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD10", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD11", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD12", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD13", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD14", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD15", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD16", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD17", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD18", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD19", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD20", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD21", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD22", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "LD23", categoria := .verificadoEstatal, nArticulos := 1, nPrimarios := 0, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "MN6_01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "MN6_02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "MN6_03", categoria := .requiereRevisionPrimaria, nArticulos := 6, nPrimarios := 3, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "PC01", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "PC02", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "PL01", categoria := .requiereRevisionPrimaria, nArticulos := 3, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "PL02", categoria := .verificadoEstatal, nArticulos := 3, nPrimarios := 0, nEstatales := 3, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "PR6_01", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "PR6_02", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "R04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R05", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 833, urlOficialOk := true, sinRastroComercial := true },
  { id := "R06", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "R07", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R08", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "R09", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R10", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R11", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R12", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R13", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 833, urlOficialOk := true, sinRastroComercial := true },
  { id := "R14", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "R15", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "R16", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "RC01", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RC02", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RC03", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM01", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM05", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM06", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM07", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM08", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM09", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM10", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM11", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM12", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM13", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM14", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM15", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM16", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM17", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM18", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM19", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM20", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM21", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM22", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RM23", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RR6_01", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 0, nEstatales := 2, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true },
  { id := "RR6_02", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RR6_03", categoria := .requiereRevisionPrimaria, nArticulos := 4, nPrimarios := 2, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "RR6_04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "SR01", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "SR02", categoria := .verificadoPrimarioRO, nArticulos := 1, nPrimarios := 1, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true },
  { id := "T06", categoria := .requiereRevisionPrimaria, nArticulos := 1, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "UV6_01", categoria := .requiereRevisionPrimaria, nArticulos := 5, nPrimarios := 2, nEstatales := 1, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "UV6_02", categoria := .requiereRevisionPrimaria, nArticulos := 6, nPrimarios := 0, nEstatales := 2, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true },
  { id := "UV6_03", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 0, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true }
]

/-- Desglose por bloque histórico (`Paso 2B`–`Fase 6C`) auditado en Fase 6D. -/
def desgloseBloques187 : List (String × Nat) := [
  ("Paso2B", 19),
  ("B1", 54),
  ("B2", 7),
  ("B3_A1", 1),
  ("B3_A2", 3),
  ("B3_A3", 3),
  ("B3_A4", 4),
  ("B3_A5", 3),
  ("B3_A6", 3),
  ("4A", 23),
  ("4B", 2),
  ("4C", 2),
  ("4D", 2),
  ("5A", 25),
  ("5B", 1),
  ("5C", 1),
  ("5D", 3),
  ("6A", 14),
  ("6B", 8),
  ("6C", 9)
]

/-- Partición exhaustiva 187/187 sin duplicados ni omisiones y validez de todos los registros. -/
theorem f6d_particion_exhaustiva_187 :
    particionExhaustiva187Ok6D registrosAuditoriaRO187 idsHistoricos187 = true := by
  decide +kernel

/-- Validez epistémica individual de los 187 registros de contraste oficial. -/
theorem f6d_todos_registros_validos :
    registrosAuditoriaRO187.all registroContrasteValido6D = true := by
  decide +kernel

/-- Correspondencia exacta 1-a-1 (0 duplicados, 0 omisiones) contra `idsHistoricos187`. -/
theorem f6d_sin_duplicados_ni_omisiones_187 :
    registrosAuditoriaRO187.map (fun r => r.id) = idsHistoricos187 ∧
    todosUnicosStr6 (registrosAuditoriaRO187.map (fun r => r.id)) = true := by
  decide +kernel

/-- Balance exacto por categoría de contraste oficial y conservación del total neto blindado. -/
theorem f6d_balance_exacto_categorias_y_neto :
    balanceCategorias6D registrosAuditoriaRO187 21 43 123 0 187 = true := by
  decide +kernel

/-- Total de hallazgos verificados verbatim contra publicaciones oficiales primarias o estatales. -/
theorem f6d_verificados_oficiales_total :
    contarCategoria6D registrosAuditoriaRO187 .verificadoPrimarioRO +
    contarCategoria6D registrosAuditoriaRO187 .verificadoEstatal = 64 := by
  decide +kernel

/-- Conservación exacta de los 20 bloques históricos (`Paso 2B`–`Fase 6C`) = 187 hallazgos. -/
theorem f6d_desglose_bloques_suma_187 :
    (desgloseBloques187.map (fun p => p.2)).foldl (· + ·) 0 = 187 := by
  decide +kernel

/-- Ausencia de hallazgos depurados por errata de compilación y preservación del total neto blindado. -/
theorem f6d_sin_depurados_preserva_neto :
    contarCategoria6D registrosAuditoriaRO187 .depuradoPorContrasteRO = 0 ∧
    totalErroresPrevios187 - contarCategoria6D registrosAuditoriaRO187 .depuradoPorContrasteRO = 187 := by
  decide +kernel

/-- Desglose auditable de los descartes históricos documentados hasta Fase 6C (`290`). -/
def descartesHistoricosDesglose290 : List (String × Nat) := [
  ("Bloques 1-5D (descartados previos a Fase 6)", 234),
  ("Fase 6A (D6A_01-D6A_19)", 19),
  ("Fase 6B (D6B_01-D6B_19)", 19),
  ("Fase 6C (D6C_01-D6C_18)", 18)
]

/-- Conservación del registro acumulado de descartes históricos (`234 + 19 + 19 + 18 = 290`). -/
theorem f6d_descartes_historicos_290 :
    (descartesHistoricosDesglose290.map (fun p => p.2)).foldl (· + ·) 0 = 290 := by
  decide +kernel

end LeyesEc.Fase6
