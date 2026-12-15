## Resumen del cambio

Describa brevemente qué corrige, actualiza o formaliza este Pull Request (enlace los issues relacionados con `Closes #...` o `Refs #...`).

## Lista de verificación obligatoria

- [ ] Exclusivamente **fuentes oficiales del Ecuador** (`.gob.ec`, `.fin.ec`, `.edu.ec`, `.mil.ec`, Registro Oficial, Asamblea Nacional, Corte Constitucional). Cero textos o concordancias de plataformas privadas comerciales.
- [ ] Si se modificó `corpus/`, `leyes/` o `reglamentos/`, se actualizaron las huellas SHA-256 y pasó `python3 -O scripts/verificar_corpus.py`.
- [ ] Si se modificó `lean/`, compila con `0 sorry`, `0 axiom` personalizados, `0 native_decide` y cobertura `#print axioms`.
- [ ] Si se modificaron scripts Python, pasan bajo `python3 -O` con `0 ast.Assert`.
- [ ] `bash scripts/validar.sh` ejecutado localmente en **VERDE**.
