# Cómo contribuir a `intelemi/ecuador-lean`

¡Las contribuciones de juristas, investigadores y desarrolladores son bienvenidas!

## Regla fundamental de fuentes oficiales

1. Toda reforma, corrección normativa o cotejo debe basarse **exclusivamente en fuentes oficiales del Ecuador**:
   - Registro Oficial: https://www.registroficial.gob.ec/
   - Asamblea Nacional: https://www.asambleanacional.gob.ec/
   - Corte Constitucional: https://www.corteconstitucional.gob.ec/
   - Repositorios estatales oficiales (`.gob.ec`, `.fin.ec`, `.edu.ec`, `.mil.ec`).
2. **Estrictamente prohibido** copiar textos, concordancias, notas editoriales o PDFs de plataformas comerciales privadas.
3. **Estrictamente prohibido PII** en datasets operativos bajo `datos/` o verificadores en `Operacion/`.

## Flujo de verificación técnica

1. Para cambios en corpus/reglamentos: ejecute `python3 -O scripts/verificar_corpus.py`.
2. Para cambios en pruebas formales Lean 4: todo módulo en `lean/LeyesEc/` debe compilar en **Lean 4.36.0** puro (`0 sorry`, `0 axiom` personalizados, `0 native_decide`) con cobertura `#print axioms`.
3. Para cambios en scripts Python: ejecute bajo `python3 -O` con `0 ast.Assert`.
4. Antes de abrir un Pull Request, ejecute `bash scripts/validar.sh` y confirme salida `VALIDACION MONOREPO ECUADOR-LEAN: VERDE`.

## Licencias de las contribuciones

- Código, scripts, informes y módulos Lean 4: **Apache 2.0** (ver `LICENSE`).
- Textos normativos oficiales (`leyes/`, `corpus/`, `reglamentos/`): **CC0 1.0 Dominio Público** (ver `LICENSE-DATA`).
