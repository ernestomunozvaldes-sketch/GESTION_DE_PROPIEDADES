---
description: Desarrolla una feature de punta a punta con el flujo de calidad y seguridad de la app.
argument-hint: <descripción de la feature>
---

Vas a desarrollar esta feature de forma completa y segura:

**Feature:** $ARGUMENTS

Sigue este flujo, en orden. No saltes pasos:

1. **Modela amenazas.** Aplica la skill `threat-model`: describe la feature e
   identifica riesgos (STRIDE) con sus mitigaciones. Si la feature es puramente
   visual y no toca datos/permisos/dinero, puedes anotarlo y seguir.

2. **Diseña.** Si la feature es transversal o afecta el modelo de datos, delega en
   el subagente `architect` para un plan. Si es acotada, haz un plan breve tú mismo.
   Confirma el modelo de datos (tablas, `org_id`, RLS necesaria).

3. **Implementa.**
   - Backend/datos: aplica la skill `secure-api` (authz → validación → org_id → error).
   - UI: aplica la skill `ui-kit` (minimalista, responsiva, WCAG AA).
   - Cada tabla nueva incluye su policy RLS en la misma migración.

4. **Testea.** Delega en el subagente `qa-engineer`: unit + E2E, incluyendo el caso
   cross-tenant. No sigas si hay tests en rojo.

5. **Revisa seguridad.** Delega en el subagente `security-reviewer` sobre el diff.
   Resuelve todo hallazgo CRÍTICO/ALTO antes de cerrar.

6. **Cierra.** Resume qué se hizo, qué amenazas se mitigaron y qué quedó fuera de
   alcance. Deja el árbol listo para commit (el hook de calidad correrá al commitear).

Muéstrame las decisiones importantes conforme avanzas; no me pidas confirmación en
cada micro-paso.
