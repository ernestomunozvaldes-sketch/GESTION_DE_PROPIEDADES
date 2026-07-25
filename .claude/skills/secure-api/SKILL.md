---
name: secure-api
description: Patrón obligatorio para escribir backend seguro en esta app inmobiliaria multi-tenant. Úsalo SIEMPRE que crees o modifiques un endpoint (route handler), Server Action, o cualquier código que lea/escriba en la base de datos o maneje datos de usuario. Define el orden authz → validación → acceso a datos con aislamiento por org_id, y cómo manejar errores sin filtrar información.
---

# Secure API — patrón de endpoint

Todo endpoint, Server Action o acceso a datos sigue **este orden**. Sin excepciones.

## Los 5 pasos, en orden

```ts
// 1) AUTENTICACIÓN — ¿quién es?
const session = await getSession()
if (!session) return unauthorized() // 401

// 2) AUTORIZACIÓN — ¿puede hacer ESTO sobre ESTE recurso?
//    Incluye SIEMPRE el chequeo de organización.
if (!can(session.user, 'propiedad:editar', { orgId: session.orgId })) {
  return forbidden() // 403
}

// 3) VALIDACIÓN — parsea la entrada con Zod. Rechaza lo no esperado.
const parsed = PropiedadSchema.safeParse(input)
if (!parsed.success) return badRequest(parsed.error) // 400

// 4) ACCESO A DATOS — SIEMPRE acotado por org_id, con queries parametrizadas.
const { data, error } = await supabase
  .from('propiedades')
  .update(parsed.data)
  .eq('id', id)
  .eq('org_id', session.orgId) // aislamiento tenant también en la app
// (y RLS en Postgres respaldándolo — ver más abajo)

// 5) RESPUESTA / ERROR — nunca filtres detalles internos.
if (error) { logServer(error); return serverError() } // genérico al cliente
return ok(data)
```

## Reglas duras

1. **Nunca saltes el paso 2.** Autenticado ≠ autorizado. Verifica permiso Y org.
2. **`org_id` en toda query de negocio.** Lectura, escritura, borrado. El filtro en
   la app NO sustituye a RLS: es una segunda capa.
3. **RLS en Postgres es la fuente de verdad del aislamiento.** Cada tabla de negocio
   debe tener una policy tipo `org_id = auth.jwt()->>'org_id'`. Si creas una tabla,
   creas su RLS en la misma migración.
4. **Zod en la frontera.** Nada de usar `input`/`body` sin parsear. `safeParse`, no `parse`.
5. **IDs desde el servidor, no confíes en el cliente** para `org_id` ni `user_id`;
   tómalos de la sesión.
6. **Errores:** al cliente mensaje genérico y código correcto (400/401/403/404/500);
   el detalle solo al log del servidor, sin PII.
7. **Sin SQL crudo interpolado.** Query builder o parámetros.

## Datos sensibles

RUT, contratos, montos, correos: devuélvelos solo si la vista los usa. Selecciona
columnas explícitas (`.select('id,titulo,comuna')`), no `select('*')` por defecto.

## Antes de cerrar el endpoint

- [ ] Pasos 1-5 en orden.
- [ ] `org_id` en la query y RLS en la tabla.
- [ ] Entrada validada con Zod.
- [ ] Probado el caso cross-tenant (org A no toca datos de org B).
- [ ] Errores sin fugas.
