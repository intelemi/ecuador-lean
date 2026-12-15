# Pilar 2 — `Estado/` (Grafo Tipado Bitemporal del Sector Público — Art. 225 CRE)

Pilar institucional de **`intelemi/ecuador-lean`** (`0.1.0-dev`). Modela la arquitectura completa del Sector Público del Ecuador como un **grafo tipado bitemporal de 7 relaciones** (no un simple árbol jerárquico de subordinación).

## Las 7 relaciones canónicas del Estado (`Estado/esquema_grafo_7_relaciones.json`)

1. `adscripcion` — Dependencia orgánica y adscripción administrativa (subgrafo DAG acíclico).
2. `competencia` — Rectoría sectorial y titularidad competencial (Arts. 261–267, 303, 313, 353 CRE).
3. `delegacion` — Delegación ejecutiva (Art. 149 CRE) y creación/delegación a Empresas Públicas LOEP (subgrafo DAG acíclico).
4. `control` — Control externo (Contraloría Art. 211), supervisión técnica (Superintendencias Art. 213), evaluación CACES y control constitucional (Corte Constitucional Art. 436).
5. `coordinacion` — Cooperación horizontal sin subordinación (Art. 226 y Art. 238 CRE: entre Funciones, Estado Central–GADs, GAD Provincial–Municipal, Autonomía Universitaria Art. 355).
6. `jurisdiccion` — Instancias jurisdiccionales (Función Judicial Art. 178, Justicia Indígena Art. 171, TCE Art. 221) y articulación territorial (parroquial/cantonal/provincial y regímenes especiales).
7. `sucesion` — Sucesión y subrogación legal de entidades extintas o fusionadas hacia sucesoras activas, documentando vacíos de subrogación (subgrafo DAG acíclico).

## Artefactos y expansión hacia Fase 7C

- Contrato formal: `Estado/esquema_grafo_7_relaciones.json`
- Catálogo bitemporal verificado en kernel: `fuentes/instituciones_estado.json` (`197` instituciones: `98` activas + `99` extintas/subrogadas; `203` aristas tipadas)
- Módulos Lean 4: `lean/LeyesEc/Instituciones.lean` (`LeyesEc.Instituciones`) y `lean/LeyesEc/Estado.lean` (`LeyesEc.Estado`)
- **Fase 7C:** expansión sobre datasets oficiales externos en `datos/estado/` (Catálogo del Sector Público completo, DPA INEC con 24 Prefecturas, 221 Municipios y parroquias + piloto vertical Santo Domingo).
