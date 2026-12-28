# Sitio web — Escuela de Diseño UDP

Sitio **estático** (HTML + CSS + JavaScript, sin servidor ni base de datos)
de la Escuela de Diseño de la Universidad Diego Portales. Este repositorio
es además la **fuente para la migración a WordPress** que hará la agencia.

**Sitio en línea:** https://emiguerra.github.io/diseno-web-udp/

---

## Antes de empezar: qué está publicado y dónde

Hay **dos sitios en línea** y se confunden con facilidad:

| | Qué es | Quién lo mantiene |
|---|---|---|
| https://emiguerra.github.io/diseno-web-udp/ | Este repositorio, publicado por GitHub Pages. Sitio estático y fuente de la migración. | Este repo |
| https://diseno.udp.cl/ | El **sitio oficial** de la Escuela, ya en WordPress. | La agencia |

El sitio oficial **no lee este repo en vivo**, salvo una excepción:

- `cursos/convenios-3d.html` se carga por iframe desde GitHub Pages dentro de
  `https://diseno.udp.cl/escuela/`. **Si se mueve o se renombra, el mapa de
  convenios del sitio oficial se rompe.**
- `cursos/diagrama-03-equipo.html` está en el sitio oficial como una **copia**
  subida a WordPress (`/cms/wp-content/uploads/2026/12/diagrama-03-equipo-1.html`),
  con las fuentes y los retratos incrustados en base64. Editar aquí no cambia
  esa copia: hay que regenerarla y volver a subirla.
- La **malla** del sitio oficial fue reescrita como bloque nativo de WordPress.
  Ya no es una copia de este repo: ver *Malla · tres copias* más abajo.

### El organigrama vigente es el Diagrama 03

El organigrama tuvo tres generaciones. Solo la última está en uso:

1. `constelacion.html` (+ celular) — **superada**, en `cursos/archivo/`
2. `diagrama-01-organigrama.html` (+ celular) — **superada**, en `cursos/archivo/`
3. **`cursos/diagrama-03-equipo.html` — vigente.** Es el que publica el sitio
   oficial y el que carga `nosotros.html`. Responsivo en un solo archivo: no
   tiene variante celular aparte.

Ver [`cursos/archivo/LEEME.md`](cursos/archivo/LEEME.md).

### Malla · tres copias, tres estados

| Dónde | Estado |
|---|---|
| `https://diseno.udp.cl/escuela/#malla` | Datos idénticos al repo (48 celdas, 0 diferencias). Aporta vista lista, créditos en cada celda, celdas accesibles (`<button>`, `aria-*`) y la descarga del plan **2027**. Le falta el filtro de mención dentro del pop-up. |
| [cursos/malla-interactiva.html](cursos/malla-interactiva.html) | **La copia a editar.** Única con el filtro de mención dentro del pop-up del curso. Le faltan vista lista, créditos en la celda y celdas accesibles, y enlaza el PDF **2025-1**. |
| [nosotros.html](nosotros.html) (bloque embebido) | La más antigua: mismas 45 asignaturas, pero **32 con descripciones de relleno** (`"Formación complementaria."`). También enlaza el PDF **2025-1**. |

Al editar la malla, editar `cursos/malla-interactiva.html` —es la copia más
completa del repo— y recordar que el bloque de `nosotros.html` es otro archivo.

---

## Entradas rápidas

### Para la agencia (migración a WordPress)

| Necesito… | Dónde está |
|---|---|
| **Todas las imágenes, videos y PDF del sitio** | [Carpeta en el Drive de Comunicaciones](https://drive.google.com/drive/folders/1cJ89TGm70fkbv0soU-sbqInn8e_AwD4-) (mismas rutas que en los JSON) |
| **Saber qué imagen va dónde** | [Guía de imágenes](documentacion/imagenes-traspaso-agencia.txt) · [Inventario archivo por archivo](documentacion/inventario-imagenes.csv) |
| **Proyectos del portafolio** (título, autor, portada, carpeta con sus fotos) | [portafolio.csv](documentacion/portafolio.csv) · datos completos en [portafolio-data.json](portafolio-data.json) |
| **Cursos con sus descripciones** | [Lista para leer](documentacion/cursos-organigrama.md) · [Tabla para importar](documentacion/cursos-organigrama.csv) · datos en [cursos.json](cursos/datos_catalogo/cursos.json) |
| **Fotos de docentes** (nombradas `nombre-apellido-NN.jpg`, `-01` = foto principal) | Carpeta `docentes/` dentro de la [carpeta del Drive](https://drive.google.com/drive/folders/1cJ89TGm70fkbv0soU-sbqInn8e_AwD4-) |
| **Textos del sitio** | [contenido.json](contenido.json) |
| **Agenda curada** | [agenda-data.json](agenda-data.json) |
| **Formularios** (oportunidad laboral, visita FAAD) | Ver [sección 4](#4-formularios) |

> Importante: **54 archivos no están en ningún JSON** (noticias, programas,
> convenios, red UDP, laboratorios…); están escritos directamente en las
> páginas y en `assets/js/main.js`. El [inventario](documentacion/inventario-imagenes.csv)
> los marca con la nota *"Solo en código"*.

### Páginas del sitio

| Página | En línea | Archivo |
|---|---|---|
| Portada y proyectos | [ver](https://emiguerra.github.io/diseno-web-udp/) | [index.html](index.html) |
| Nosotros (escuela, docentes, malla, organigrama → Diagrama 03) | [ver](https://emiguerra.github.io/diseno-web-udp/nosotros.html) | [nosotros.html](nosotros.html) |
| Noticias (incluye Laboral) | [ver](https://emiguerra.github.io/diseno-web-udp/noticias.html) | [noticias.html](noticias.html) |
| Explora | [ver](https://emiguerra.github.io/diseno-web-udp/explora.html) | [explora.html](explora.html) |
| Postula (incluye Visita FAAD) | [ver](https://emiguerra.github.io/diseno-web-udp/postula.html) | [postula.html](postula.html) |
| Diagrama 02 · Proyecto Académico | [ver](https://emiguerra.github.io/diseno-web-udp/cursos/diagrama-02-proyecto-academico.html) | [cursos/diagrama-02-proyecto-academico.html](cursos/diagrama-02-proyecto-academico.html) |
| **Diagrama 03 · Equipo → organigrama → ecosistema** — organigrama vigente | [ver](https://emiguerra.github.io/diseno-web-udp/cursos/diagrama-03-equipo.html) | [cursos/diagrama-03-equipo.html](cursos/diagrama-03-equipo.html) |
| Malla Curricular · interactiva por mención y categoría | [ver](https://emiguerra.github.io/diseno-web-udp/cursos/malla-interactiva.html) | [cursos/malla-interactiva.html](cursos/malla-interactiva.html) |
| Convenios · vista de planta — **la usa el sitio oficial, no mover** | [ver](https://emiguerra.github.io/diseno-web-udp/cursos/convenios-3d.html) | [cursos/convenios-3d.html](cursos/convenios-3d.html) |
| Formulario oportunidad laboral | [ver](https://emiguerra.github.io/diseno-web-udp/formularios/oportunidad-laboral.html) | [formularios/oportunidad-laboral.html](formularios/oportunidad-laboral.html) |
| Formulario visita FAAD | [ver](https://emiguerra.github.io/diseno-web-udp/formularios/visita.html) | [formularios/visita.html](formularios/visita.html) |

### Documentación interna

| Documento | Para qué |
|---|---|
| [guia-edicion.md](documentacion/guia-edicion.md) | Cómo editar y publicar, paso a paso |
| [arquitectura.md](documentacion/arquitectura.md) | Resumen de cómo está armado el sitio |
| [respuestas-IT.txt](documentacion/respuestas-IT.txt) | Respuestas técnicas para IT / UDP |
| [plan-panel-admin.md](documentacion/plan-panel-admin.md) | Plan original de panel `/admin` (en pausa por la migración a WordPress) |
| [correcciones-agencia.md](documentacion/correcciones-agencia.md) | Lista de cambios pendientes en `diseno.udp.cl`, ficha por ficha, para enviar a la agencia |

---

## 1. Estructura del repositorio

```
/                          raíz = lo que publica GitHub Pages
├── index.html             portada y portafolio
├── nosotros.html          escuela, docentes, malla, organigrama
├── explora.html           exploración de proyectos
├── noticias.html          noticias y laboral
├── postula.html           admisión, cursos abiertos y visita FAAD
│
├── contenido.json         textos del sitio
├── portafolio-data.json   proyectos del portafolio (portada en imgUrl,
│                          carpeta con todas sus fotos en carpetaDrive)
├── agenda-data.json       eventos curados
│
├── assets/
│   ├── css/styles.css     hoja de estilos del sitio
│   ├── js/main.js         lógica del sitio
│   ├── fonts/             WorkFaAAD, Work Sans, NectoMono
│   ├── img/               imágenes (noticias/, programas/, convenios/,
│   │                      faad/, red-udp/, provisorios/ = portadas temporales)
│   ├── data/              convenios.json (coordenadas verificadas),
│   │                      plano-santiago.json (plano base del mapa)
│   ├── video/             videos de fondo (ver sección 6)
│   ├── documentos/        PDF de la malla
│   └── vendor/            librerías de terceros
│
├── cursos/
│   ├── diagrama-02-proyecto-academico.html  diagrama del proyecto académico (scrollytelling)
│   ├── diagrama-03-equipo.html    ORGANIGRAMA VIGENTE: equipo → organigrama
│   │                              → ecosistema (scrollytelling, responsivo)
│   ├── malla-interactiva.html     malla por mención y categoría
│   ├── convenios-3d.html          convenios en vista de planta
│   │                              (el sitio oficial lo carga por iframe: no mover)
│   ├── archivo/                   versiones superadas del organigrama,
│   │                              no se publican (ver archivo/LEEME.md)
│   ├── datos_catalogo/            cursos.json, cursos.csv e imagenes/
│   └── scraper_catalogo.py        regenera cursos.json desde el catálogo
│
├── formularios/
│   ├── oportunidad-laboral.html   formulario de oportunidades laborales
│   ├── visita.html                formulario de visita FAAD
│   └── formulario.css · .js       diseño y envío (comunes a ambos)
│
└── documentacion/                 guías, inventarios y tablas (ver arriba)
```

Reglas: los `.html` van en la raíz; todo recurso estático bajo `assets/`;
rutas siempre **relativas** (`assets/...`); lo que no se usa no vive en el repo,
con una sola excepción declarada: `cursos/archivo/`, que guarda las versiones
superadas del organigrama porque son la fuente documentada de datos que siguen
en uso (ver [`cursos/archivo/LEEME.md`](cursos/archivo/LEEME.md)).

---

## 2. Ver el sitio en el computador

No necesita compilación. Basta un servidor local:

```
python3 -m http.server 8000
# abrir http://localhost:8000
```

Abrir los `.html` con doble clic también funciona, pero algunas lecturas de
datos fallan por seguridad del navegador.

---

## 3. Cómo se publica

1. Se sube un cambio (*commit*) a la rama **`main`**.
2. GitHub Pages publica el sitio solo, en uno o dos minutos.
3. Se revisa en la [URL pública](https://emiguerra.github.io/diseno-web-udp/).

Cada cambio queda en el historial y se puede revertir (ver sección 7).

---

## 4. Formularios

Dos formularios con el **mismo diseño del formulario de publicación de
proyectos**, abiertos a todo público (no piden cuenta UDP):

| Formulario | Se abre desde | Avisa por correo a |
|---|---|---|
| [Oportunidad laboral](formularios/oportunidad-laboral.html) | Noticias → Laboral ("Publicar oportunidad", "Publicar oferta", "Publicar práctica") | barbara.gutierrez1@mail.udp.cl, felipe.sepulveda7@mail.udp.cl, vcm.diseno@mail.udp.cl |
| [Visita FAAD](formularios/visita.html) | Postula → Visita FaAAD ("Agendar visita", "Agendar sesión online") | Admisión (correo pendiente) |

Cómo funcionan: la página envía cada respuesta a un **Google Form**, que la
guarda en su planilla; un Apps Script dentro del formulario manda el aviso
por correo. En el sitio se abren en una ventana (`abrirFormulario()` en
`assets/js/main.js`) y quedan con la opción ya marcada según el botón.

Si se cambian las preguntas del Google Form, hay que actualizar también la
página (cada campo usa el identificador `entry.…` de su pregunta).

Los botones de correo directo de Laboral (**Práctica** y **Trabajo**)
siguen funcionando junto al formulario.

---

## 5. Datos y fuentes externas

| Bloque | Fuente |
|---|---|
| Textos | [contenido.json](contenido.json) |
| Portafolio | [portafolio-data.json](portafolio-data.json) |
| Catálogo / malla | [cursos/datos_catalogo/cursos.json](cursos/datos_catalogo/cursos.json) |
| Convenios (coordenadas) | [assets/data/convenios.json](assets/data/convenios.json) |
| Agenda | RSS de UDP vía `rss2json.com` (única lectura externa en vivo) |
| Formularios | Envían a Google Forms (ver sección 4) |

> **Seguridad:** ninguna clave, token ni endpoint privado vive en el repo.
> Las planillas de respuestas de los formularios tienen datos personales y
> **no** se copian al repositorio.

Librerías de terceros vía CDN: GSAP + ScrollTrigger, gif.js, html2canvas
(ver `assets/vendor/LEEME.md`).

El sitio **no tiene**: base de datos, backend, login real, cookies propias,
analítica, Google Fonts, Google Maps ni pasarela de pago.

---

## 6. Videos

4 de los 5 videos de fondo están en `assets/video/`. **`Facultad.mp4`
(69 MB) no está en el repo** porque supera el límite de GitHub: está en la
[carpeta del Drive](https://drive.google.com/drive/folders/1cJ89TGm70fkbv0soU-sbqInn8e_AwD4-),
en `assets/video/`. Hasta que se suba (o se pase a Vimeo/YouTube), el video
de fondo de Nosotros no se ve en el sitio en línea.

---

## 7. Diagrama 03 · ecosistema del equipo

[`cursos/diagrama-03-equipo.html`](cursos/diagrama-03-equipo.html) es una
página autocontenida (un solo archivo: datos, estilos y lógica). Cuenta el
equipo en tres momentos encadenados al scroll:

1. **Equipo** — los retratos de quienes componen la Escuela.
2. **Organigrama** — los mismos círculos ordenados por jerarquía, con las
   líneas ortogonales de dependencia.
3. **Ecosistema** — los círculos migran a un sistema de anillos: el radio
   marca el nivel jerárquico y las órbitas punteadas son las colaboraciones
   entre áreas. A los costados aparecen los 49 ramos (izquierda) y los 87
   docentes agrupados por mención (derecha); al pasar el cursor por un ramo
   se encienden sus docentes y sus menciones, y viceversa.

Reglas de diagramación que conviene no romper al editar:

- **El radio significa nivel jerárquico, y solo eso.** Por eso la escala es
  uniforme, nunca elíptica: estirar un eje haría que unas áreas parecieran
  más cercanas al centro que sus pares del mismo nivel. Lo único que se
  ajusta para acomodar el dibujo es la rotación del conjunto, que no altera
  ninguna relación.
- **El ecosistema vive dentro de un bloque fijo** (32.22%–72.22% del ancho,
  24.44%–95.56% del alto), medido para que nunca pise las listas laterales
  —ni siquiera mientras los círculos flotan—. El tamaño y el centrado se
  calculan solos a partir de ese bloque.
- **Dos módulos nunca se tocan.** El reparto angular y la escala se calculan
  iterando hasta concordar; si el conjunto pide más de 360°, los círculos y
  sus halos se achican lo justo para que quepan.

**Modo coordenadas** (herramienta de autor): con la página abierta, la tecla
`C`, el botón *+ coordenadas* o `?coord=1` activan una grilla direccionable
sobre la trama de cruces. Cada clic copia una coordenada tipo `O6 (696, 264)`
para dictar dónde va cada bloque.

Los datos del equipo, los ramos y las menciones están **dentro del archivo**
(constantes `ECO`, `CURSOS` y `NODES`), no en los JSON del sitio.

---

## 8. Convenios · vista de planta

[`cursos/convenios-3d.html`](cursos/convenios-3d.html) muestra los 16
convenios de la Escuela sobre el territorio donde efectivamente están, en
vista de planta (norte arriba): se desplaza arrastrando y se acerca con la
rueda, pero nunca gira. El archivo conserva el nombre `convenios-3d` para no
romper el link publicado. Al hacer clic en un convenio el mapa se acerca a
él, pero deja a la vista al menos su vecino más cercano para no perder el
contexto; el par convenio–proyecto titila una vez y el hover solo marca, sin
destellos. "Encuadre completo" vuelve a mostrar todo. La Facultad (República
180) se marca con un cuadrado negro: no es un convenio, es el origen de
todos. Es una página
autocontenida; los datos vienen de
[`assets/data/convenios.json`](assets/data/convenios.json), que es la fuente
a editar (el HTML lleva una copia embebida de los puntos). El plano base se carga
aparte desde `assets/data/plano-santiago.json`, así que en local hay que
abrirlo con servidor (con doble clic se ven los puntos, sin el plano).

Cómo leerlo, y qué no leerle de más:

- **Cada punto es su dirección real**, en coordenadas WGS84 del portal, no
  del barrio ni del centro de la comuna. Las direcciones se geocodificaron
  con Nominatim (OpenStreetMap) y cada ficha guarda `fuente`, `verificada`,
  `precision` y, cuando hace falta, una `nota` que explica la decisión.
- **`precision` distingue portal de calle.** Los puntos con precisión de
  calle se dibujan con el nudo punteado: es el caso de la **AOA**, de la que
  tenemos la calle (Los Militares, Las Condes) pero no el número, así que
  queda en el 5885 —el mismo edificio de oficinas que MOBIL— hasta que la
  Escuela confirme su número.
- **La planta es proporcional.** La proyección es un plano tangente local con
  los radios del elipsoide WGS84 en la latitud del encuadre: el peor par
  (MIM–Recoleta, 13 km) se desvía **31 m**, bajo un píxel a esta escala. Hay
  una sola escala para todo el dibujo, así que se puede medir con una regla.
- **Portal compartido.** Cuando dos convenios están en la misma dirección
  (MOBIL y la AOA), el segundo punto se corre unos píxeles en pantalla y se
  une con un hilo fino a la dirección real, que no se mueve.
- **El suelo es el plano de la Escuela** (`santiago web.dwg`), exportado a
  [`assets/data/plano-santiago.json`](assets/data/plano-santiago.json) con
  sus cuatro capas: manzanas (en gris, la calle queda en blanco),
  equipamiento (parques, plazas), río y límites comunales. Cubre 18 × 23 km
  dentro de su marco y el encuadre completo es ese marco.
- **Calce del plano:** el DWG viene en metros locales; sumándole `off`
  (guardado en el JSON) da UTM 19S WGS84. Ese desplazamiento sale del bloque
  insertado en el propio DWG, más un ajuste de −60 m / −30 m contra los
  límites comunales de OpenStreetMap (error típico ~14 m). Las líneas se
  simplificaron a ~1 m. Para actualizar el plano: exportar el DWG a DXF y
  repetir la conversión (capas `Manzanas`, `Equipamiento`, `Rio`, `Lim_Com`).

---

## 9. Revertir un cambio

En GitHub: abrir el historial del archivo, elegir la versión anterior y
restaurarla (*revert*). El sitio se vuelve a publicar solo.

---

## 10. Pendientes

1. **Portafolio:** depurar los datos de autores con las planillas de
   cohortes 2023–2026; corregir 3 proyectos con columnas corridas (Veo Leo,
   Diáfano, Dosimar); reemplazar las 23 portadas provisorias por las definitivas.
2. **Docentes:** identificar y nombrar las fotos de ~10 docentes que faltan.
   En el Diagrama 03 quedan **20 ramos sin docente asignado** y el código
   `DIS8VIAT1_2` figura en la base pero no en el catálogo de 49 cursos.
3. **Formularios:** agregar el correo de Admisión para los avisos de visitas.
4. **Videos:** subir `Facultad.mp4` o pasar los videos a Vimeo/YouTube.
5. **Convenios:** confirmar el número de la AOA en Los Militares (hoy está
   en el 5885, con precisión de calle); 14 de los 16 convenios siguen sin
   proyecto asociado.
6. **Repositorio:** transferirlo a la organización GitHub `disenoUDP`.
7. **Agenda:** quitar la lectura en vivo de `rss2json.com`.
8. **Malla · alinear con el sitio oficial** (ver *Malla · tres copias* arriba):
   cambiar el PDF `MALLA-DISENO-2025-1.pdf` por el plan 2027; portar la vista
   lista, el crédito visible en cada celda y las celdas accesibles
   (`<button>` + `aria-haspopup`/`aria-label` en vez de `onclick` en `<div>`);
   y llevar al bloque de `nosotros.html` las 32 descripciones que allí siguen
   siendo texto de relleno.
9. **Diagrama 03:** el sitio oficial corrigió "Postgrado" por **"Posgrado"**
   solo en su copia subida a WordPress. Traer esa corrección al repo, o volverá
   el error la próxima vez que se regenere el archivo.
10. **Laboratorios:** `nosotros.html` declara **6** y el sitio oficial lista
    **7** núcleos (LID, Lab 360, Lab OTF, Centro Editorial, LINC, Labtex y
    Lab Biomateriales). Confirmar la cifra con la Escuela.
