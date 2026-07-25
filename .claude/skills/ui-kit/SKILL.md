---
name: ui-kit
description: Sistema de diseño de la app inmobiliaria. Úsalo SIEMPRE que crees o modifiques interfaz (páginas, componentes React, formularios, layouts, estilos Tailwind). Define tokens, principios minimalistas, patrones responsivos mobile-first y reglas de accesibilidad WCAG 2.1 AA para que toda la UI se vea y se comporte como un solo producto coherente.
---

# UI Kit — sistema de diseño

Objetivo: interfaz **minimalista, atractiva, responsiva y accesible**, coherente en
toda la app. Cuando toques UI, aplica esto.

## Principios

1. **Menos es más.** Espacio en blanco generoso, jerarquía clara, una acción
   primaria por pantalla. Nada de adornos que no comuniquen.
2. **Mobile-first.** Diseña primero para pantalla chica; escala hacia arriba con
   breakpoints de Tailwind (`sm md lg xl`). El corredor usa el móvil en terreno.
3. **Consistencia > creatividad.** Reutiliza componentes y tokens antes de inventar.

## Design tokens (usar vía Tailwind, no hex sueltos)

- **Color:** una paleta neutra (grises) + 1 color de marca + semánticos (éxito,
  advertencia, error). Definidos en `tailwind.config` bajo `theme.extend.colors`.
  Nunca escribas `#3b82f6` en un componente; usa la clase del token.
- **Tipografía:** una familia (ej. Inter). Escala: `text-sm` cuerpo secundario,
  `text-base` cuerpo, `text-lg/xl/2xl` títulos. Máx 3 pesos.
- **Espaciado:** múltiplos de 4 (escala default de Tailwind). Ritmo vertical constante.
- **Radios y sombras:** un radio (`rounded-lg`) y sombras suaves y escasas.
- **Modo claro/oscuro:** soporta ambos con variantes `dark:`.

## Componentes base (crear en `components/ui/`)

`Button` (primary/secondary/ghost/destructive), `Input`, `Select`, `Card`, `Table`,
`Badge`, `Dialog`, `Toast`. Cada uno: accesible por teclado, con estados
`hover/focus/disabled/loading`.

## Accesibilidad (WCAG 2.1 AA) — obligatorio

- Contraste texto ≥ 4.5:1 (3:1 en texto grande). Verifícalo al elegir colores.
- Todo control alcanzable y operable por teclado; `focus` visible siempre.
- `label` asociado a cada input; errores anunciados (`aria-invalid`, `aria-describedby`).
- Imágenes con `alt`; iconos-botón con `aria-label`.
- No comuniques estado solo con color (añade icono o texto).

## Patrones responsivos

- Layout con CSS Grid/Flex; nunca ancho fijo en px para contenedores.
- Tablas de datos: en móvil colapsan a tarjetas o hacen scroll horizontal dentro de
  su propio contenedor (nunca scroll horizontal de toda la página).
- Imágenes `max-width:100%`.

## Checklist antes de dar por hecha una pantalla

- [ ] Se ve bien de 360px a 1440px.
- [ ] Navegable solo con teclado, con foco visible.
- [ ] Contraste AA verificado.
- [ ] Usa tokens/componentes, no valores sueltos.
- [ ] Estados de carga, vacío y error contemplados.
