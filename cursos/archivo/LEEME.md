# Archivo · versiones superadas del organigrama

Nada de esta carpeta se publica ni se carga desde el sitio. Se conserva solo
como registro del trabajo previo. **Para el organigrama vigente, usar
[`cursos/diagrama-03-equipo.html`](../diagrama-03-equipo.html).**

El organigrama pasó por tres generaciones. Las dos primeras viven aquí:

| Archivo | Qué era | Reemplazado por |
|---|---|---|
| `constelacion.html` | 1ª generación, escritorio. Constelación de ciclos, menciones, laboratorios y docentes. | Diagrama 01 |
| `constelacion-mobile.html` | Ídem, versión celular (≤ 768 px). Lee `datos_catalogo/cursos.json`. | Diagrama 01 · celular |
| `diagrama-01-organigrama.html` | 2ª generación, escritorio. Organigrama → constelación con scrollytelling. Redirige solo a la versión celular bajo 820 px. | Diagrama 03 |
| `diagrama-01-organigrama-mobile.html` | Ídem, versión celular. | Diagrama 03 (responsivo, un solo archivo) |

## Por qué siguen aquí y no borrados

Son la fuente de datos documentada de dos piezas que sí están vivas:

- `cursos/convenios-3d.html` tomó de `constelacion.html` los proyectos y su
  vínculo con los convenios.
- `cursos/diagrama-03-equipo.html` heredó de Diagrama 01 el set de datos del
  equipo y el contenido de las menciones.
- `documentacion/cursos-organigrama.md` lista los 49 cursos agrupados como en
  `constelacion.html`.

Si alguna vez hay que rastrear de dónde salió un dato, el rastro está aquí.

## Si se mueven o se borran

Las rutas internas ya quedaron ajustadas a esta carpeta (`../../assets/…`,
`../datos_catalogo/…`). Al moverlos otra vez hay que rehacer ese ajuste y
corregir las menciones en los tres archivos de la lista de arriba.
