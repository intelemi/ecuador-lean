# Pilar 1 — `Normativa/` (Pirámide de Kelsen Art. 425 CRE)

Pilar normativo de **`intelemi/ecuador-lean`** (versión `0.1.0-dev`, previo a `v0.1.0`). Formaliza el ordenamiento jurídico de la República del Ecuador con modelo **bitemporal** (`tiempo_validez` y `tiempo_conocimiento`) en **Lean 4.36.0** y **Z3 5.5.0**.

## Alcance del pilar

- **Peldaño 1 — Constitución de la República del Ecuador:** formalización al **100 %** (`507 / 507` unidades vigentes en `LeyesEc.Fase7.Constitucion100` y `ConstitucionMotores`, `0` unidades sin clasificar).
- **Pirámide Art. 425 CRE (`LeyesEc.Jerarquia` y `LeyesEc.Normativa`):** 9 peldaños exactos, 21 tipos de cuerpos normativos (Códigos Orgánicos vs. Ordinarios, Tratados DDHH Art. 424 inc. 2, Decisiones CAN, Reglamentos Generales, Ordenanzas, Sentencias CC Art. 436) y motor `resolverAntinomia`.
- **Corpus vigente estructurado:** `420` leyes vigentes (`leyes/`, `corpus/`), `16` reglamentos generales vigentes (`reglamentos/`), `41` sentencias CCE (`fuentes/sentencias/`) y registro bitemporal de `436` cuerpos en `fuentes/registro_normas_bitemporal.json`.
- **Hoja de ruta hacia `v0.1.0`:**
  - **Fase 7B:** Peldaño 2 (Tratados DDHH/CAN/OIT) + Peldaño 3 (100 % Leyes y Códigos Orgánicos) + sentencias CC diferidas/moduladas + benchmark semántico.
  - **Fase 7D:** Peldaño 4 (100 % Leyes y Códigos Ordinarios) + Ordenanzas GADs prioritarios (Quito, Guayaquil, Cuenca y Santo Domingo).

## Módulos Lean 4 relacionados

- `lean/LeyesEc/Normativa.lean` (`LeyesEc.Normativa`)
- `lean/LeyesEc/Jerarquia.lean` (`LeyesEc.Jerarquia`)
- `lean/LeyesEc/Fase7/ConstitucionMotores.lean` y `Constitucion100.lean`
- `lean/LeyesEc/Ejecutable/`, `lean/LeyesEc/Fase4/`, `lean/LeyesEc/Fase5/`, `lean/LeyesEc/Fase6/`

> **Aviso legal:** La única fuente jurídicamente vinculante en el Ecuador es el Registro Oficial (https://www.registroficial.gob.ec/).
