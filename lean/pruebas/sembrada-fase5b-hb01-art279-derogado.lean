-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
import LeyesEc.Corpus.C04
open LeyesEc LeyesEc.Corpus LeyesEc.Fase5 LeyesEc.Fase5.MotorHibrido
example :
    esHuecoCoip279Certificado
      (mutarEstadoUnidad5 «codigo-organico-integral-penal» "art-279" .derogado)
      309 12 40000 = true := by
  decide +kernel
