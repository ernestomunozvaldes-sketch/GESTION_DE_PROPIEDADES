# GESTION_DE_PROPIEDADES

App web de **gestión de propiedades para corredores y propietarios**. Multi-tenant:
un mismo despliegue sirve a varias corredoras, cada una con sus propietarios,
inquilinos, propiedades, contratos y pagos.

Este archivo define los **no-negociables**. Aplican siempre, en cada cambio, sin
que haga falta pedirlo.

---

## Stack

- **Frontend:** Next.js (App Router) + React + TypeScript + Tailwind CSS.
- **Backend/DB:** Supabase (Postgres + Auth + Storage). Acceso vía cliente de Supabase.
- **Validación:** Zod en cada frontera de entrada (API, Server Actions, forms).
- **Tests:** Vitest (unit) + Playwright (E2E).
- **Deploy:** Vercel. CI en GitHub Actions.
- Gestor de paquetes: `npm`.

## No-negociables de seguridad

1. **Multi-tenancy por `org_id`.** Toda tabla de negocio lleva `org_id`. El
   aislamiento se hace con **Row Level Security (RLS) en Postgres**, no solo en
   código. Nunca confíes en filtrar por `org_id` únicamente en la app.
2. **Autorización antes que lógica.** Cada endpoint / Server Action verifica
   *quién* es el usuario y *si puede* tocar ese recurso, ANTES de ejecutar nada.
3. **Validar toda entrada con Zod.** Nada de `req.body` sin parsear. Rechaza por
   defecto; acepta solo lo que el esquema permite.
4. **Nunca SQL crudo con interpolación de strings.** Usa el query builder /
   consultas parametrizadas de Supabase.
5. **Secretos solo en variables de entorno.** Jamás claves, tokens ni cadenas de
   conexión en el código. El cliente lleva únicamente `NEXT_PUBLIC_*`.
6. **Datos personales (RUT, contratos, pagos) son sensibles.** Mínima exposición:
   no los envíes al cliente si no se van a mostrar. Log sin PII.
7. **Errores sin fugas.** Al usuario, mensaje genérico; el detalle va al log del
   servidor.

## Convenciones de código

- TypeScript estricto. Sin `any` salvo justificación en comentario.
- Componentes de UI: usar el sistema de diseño (skill `ui-kit`). Mobile-first,
  accesible (WCAG 2.1 AA).
- Endpoints y Server Actions: seguir el patrón de la skill `secure-api`.
- Nombres de archivos y variables en inglés; textos de UI en español.

## Flujo de trabajo

- Feature nueva → usar `/nueva-feature` (modela amenazas → diseña → implementa →
  testea → revisa seguridad).
- Antes de cerrar cualquier cambio con riesgo de seguridad → subagente
  `security-reviewer` o `/audit-seguridad`.
- Un commit no se cierra con lint, typecheck o tests en rojo (lo fuerza el hook
  de calidad en `.claude/settings.json`).

## Mapa de la "fábrica" de agentes

- `.claude/agents/` → subagentes (trabajo aislado con veredicto): `security-reviewer`,
  `qa-engineer`, `architect`.
- `.claude/skills/` → conocimiento que se auto-activa: `ui-kit`, `secure-api`,
  `threat-model`.
- `.claude/commands/` → flujos que disparas tú: `/nueva-feature`, `/audit-seguridad`.
- `.claude/hooks/` → automatización obligatoria (quality gate en cada commit).
