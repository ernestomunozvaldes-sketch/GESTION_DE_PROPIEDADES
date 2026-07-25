---
description: Auditoría de seguridad del código pendiente (o de un área indicada) contra OWASP y las reglas multi-tenant.
argument-hint: [área o ruta opcional; por defecto, el diff de la rama]
---

Ejecuta una auditoría de seguridad.

**Alcance:** $ARGUMENTS
(Si está vacío, audita el diff de la rama actual contra su base.)

Pasos:

1. Determina el alcance: si me dieron una ruta/área, cíñete a ella; si no, usa
   `git diff` de la rama.
2. Delega en el subagente `security-reviewer` con ese alcance.
3. Recoge su informe y preséntame:
   - **Veredicto** (aprobado / con observaciones / rechazado).
   - **Hallazgos priorizados** con archivo:línea, escenario de abuso y mitigación.
4. Para cada hallazgo CRÍTICO o ALTO, propón el arreglo concreto. Si te lo autorizo,
   aplícalo aplicando la skill `secure-api`; si no, déjalo como recomendación.

Presta atención especial al aislamiento multi-tenant (`org_id` + RLS): un fallo ahí
es siempre crítico en esta app.
