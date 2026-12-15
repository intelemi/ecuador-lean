# Pilar 4 — `Operacion/` (Transparencia LOTAIP, Escalas LOSEP y Sistemas Ciudadanos)

Formalización en **Lean 4.36.0** + **Z3 5.5.0** estrictamente con **`0 PII`** (cero cédulas, cero nombres propios, cero RUCs de personas naturales, cero correos privados):

- **Especificaciones Lean 4 (`lean/LeyesEc/Operacion/`):**
  - `LeyesEc.Operacion.TransparenciaLOSEP`: matriz mensual obligatoria Art. 19 LOTAIP 2023 (7 rubros troncales) con rechazo formal de cualquier matriz con PII o enlaces HTTP 404, más escalas oficiales **MDT-2024-039** (10 grados NJS) y **20 grados LOSEP** con respeto estricto `< USD 5.072,00` (Disposición General Séptima LOSEP).
  - `LeyesEc.Operacion.Ciudadania`: motores ciudadanos calculables en aritmética entera exacta:
    - **IESS:** tasas personal/patronal (`9,45 % + 11,15 %` privado, `11,45 % + 9,15 %` público, `17,60 %` voluntario), fondo de reserva, jubilación ordinaria por vejez (Arts. 185/188 LSS + Res. C.D. 100/554) y 36 coeficientes (`5..40` años).
    - **SRI:** tabla IR Personas Naturales 2026 en centavos exactos (`Res. NAC-DGERCGC25-00000043`), rebaja gastos personales por cargas familiares (**Art. 10-innum-2 LRTI**: `7..20` CFB × `18 %`) y tarifas societarias Art. 37 LRTI (`25 %` / `28 %` / `22 %`).
    - **CNE:** motores exactos **D'Hondt** (vigente desde reforma `24-07-2025`, R.O. 2S 88) vs. **Webster** (2020–jul. 2025, elecciones feb. 2025) con teorema universal de conservación de escaños y validación cruzada contra `LeyesEc.Fase7B.NivelA.CodigoDemocracia` (`151` vs. `149` escaños).
    - **LOEP:** validación de creación legal, control CGE y límites de Empresas Públicas.
- **Snapshots oficiales anonimizados fuera de `.lean` (`datos/operacion/`):**
  - `escala_salarial_mdt.json`, `lotaip_santo_domingo.json` (`EP-CONST` `128` plazas + diagnóstico `4` entidades piloto), `lotaip_entidades_nacionales.json` (`MEF`/`MINTEL`/`MIDENA` `3.910` plazas), `parametros_ciudadania.json` (`4.038` plazas totales verificadas, `100 %` bajo techo presidencial).
- **Hallazgos reales certificados:** `G7C_05` (`P1-alto`, EP-CONST `NJS5` `+USD 171,00` sobre MDT-2024-039), `G7C_06` (`P1-alto`, ruptura LOTAIP `420+` enlaces HTTP 404 en EPMAPA-SD), `G7C_07` (`P2-medio`, discrepancia aritmética portal Asamblea Nacional `68/151 = 45,03 % ≠ 43,71 %`).
