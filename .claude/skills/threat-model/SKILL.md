---
name: threat-model
description: Modelado de amenazas ligero (STRIDE) para features nuevas de la app inmobiliaria. Úsalo al comenzar una feature que maneje datos, dinero, permisos o identidad (contratos, pagos, invitaciones, roles) para identificar riesgos ANTES de implementar y decidir sus mitigaciones. Produce una tabla corta de amenazas → mitigación, no un documento largo.
---

# Threat Model — STRIDE ligero

Antes de construir una feature con datos, dinero, permisos o identidad, dedica 5
minutos a esto. Salida = tabla breve y accionable, no un informe.

## Paso 1 — Describe la feature en 3 líneas

Qué hace, qué datos toca, quién la usa (rol) y a través de qué (endpoint/pantalla).

## Paso 2 — Recorre STRIDE

Para cada letra, pregunta "¿cómo abusaría alguien de esto?". En esta app, presta
atención especial a **Elevation** e **Information disclosure** por el multi-tenancy.

| Letra | Amenaza | Pregúntate |
|---|---|---|
| **S** — Spoofing | Suplantar identidad | ¿Se verifica quién es? ¿Sesiones/tokens sólidos? |
| **T** — Tampering | Alterar datos | ¿Puede modificar montos, contratos o `org_id` en la petición? |
| **R** — Repudiation | Negar una acción | ¿Hay registro/auditoría de acciones sensibles (pagos)? |
| **I** — Info disclosure | Fuga de datos | ¿Puede ver datos de otra org o PII que no le toca? |
| **D** — Denial of service | Tumbar/saturar | ¿Entrada sin límite? ¿Consultas caras sin paginar? |
| **E** — Elevation | Ganar privilegios | ¿Puede actuar como admin/otra org? ¿IDOR? |

## Paso 3 — Tabla de salida

```
| # | Amenaza (STRIDE) | Escenario concreto | Severidad | Mitigación | ¿Dónde? |
|---|------------------|--------------------|-----------|-----------|---------|
| 1 | I (disclosure)   | Corredor A pide /contrato/55 de org B | Alta | Filtro org_id + RLS + test cross-tenant | secure-api |
```

Solo lista amenazas **plausibles** para esta feature; no rellenes las 6 letras por
obligación. Cada fila debe terminar en una mitigación concreta que luego se
implementa (normalmente con la skill `secure-api`) y se testea (subagente `qa-engineer`).
