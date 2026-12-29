# Correcciones pendientes en diseno.udp.cl

**Para:** la agencia a cargo de `diseno.udp.cl`
**Fecha del contraste:** 28 de diciembre de 2026
**Página revisada:** https://diseno.udp.cl/escuela/

Este documento reemplaza los envíos anteriores. Cada punto dice **dónde**
está, **qué** dice hoy, **qué** debe decir y **cómo comprobarlo**. Nada de lo
que aparece aquí requiere interpretar el repositorio: son cambios de contenido
en WordPress.

---

## 0. Lo que ya está correcto — no hay que tocarlo

Conviene decirlo primero, porque acota el trabajo a lo de abajo.

**El contenido de la malla está al día.** Contrastamos las 48 celdas una por
una contra el repositorio: **cero diferencias** en código de asignatura,
créditos, duración, descripción y categoría. Los textos de las cuatro
menciones, las nueve categorías y los tres ciclos coinciden carácter por
carácter. **No hay que revisar ningún dato de ningún curso.**

Lo que sí cambia en la malla es **dónde se ubica** el filtro de mención: ver
el punto 7.

**El organigrama está al día.** El archivo
`/cms/wp-content/uploads/2026/12/diagrama-03-equipo-1.html` es idéntico al del
repositorio salvo el empaquetado (las fuentes y los retratos van incrustados,
lo cual está bien) y una mejora que ustedes hicieron y nosotros no teníamos
("Posgrado" en vez de "Postgrado"). **El contenido del diagrama no cambia.** Lo
que sí cambió en el repositorio es el comportamiento: ahora cada docente del
organigrama enlaza a su ficha. Hay que volver a subir el archivo (ver punto 8).

**Lo que sí está desfasado es otra cosa:** las listas de **Equipo docente** y
**Núcleos**, que se mantienen como contenido de WordPress aparte del diagrama.
Por eso enviar el link del diagrama no resolvía nada: el diagrama ya estaba
bien.

---

## 1. Errores de redacción en cargos — 2 fichas

### 1.1 Claudio Fredes

- **Dónde:** `/escuela/`, sección Equipo · ficha `/docentes/claudio-fredes/`
- **Dice:** `Secretario Académica Escuela de Diseño`
- **Debe decir:** `Secretario Académico Escuela de Diseño`
- **Qué cambia:** una letra, `Académica` → `Académico`.

### 1.2 Antonieta Aguayo

- **Dónde:** `/escuela/`, sección Equipo · ficha `/docentes/antonieta-aguayo/`
- **Dice:** `Secretaria de Estudios Escuela de Arte, Creación Textil con Técnicas Híbridas`
- **Problema:** el campo *cargo* tiene dos datos pegados. "Creación Textil con
  Técnicas Híbridas" es el nombre de una asignatura, no parte de un cargo.
- **Debe decir:** `Secretaria de Estudios Escuela de Arte`
- **Y además:** mover "Creación Textil con Técnicas Híbridas" al campo que
  corresponda (asignatura que dicta), o borrarlo si no hay dónde ponerlo.

---

## 2. Un nombre escrito de dos formas en la misma página

**Joaquín Bejares / Joaquín Béjares.** La página usa las dos grafías:

| Dónde | Cómo aparece |
|---|---|
| Sección Núcleos, encargado de LINC | `Joaquín Béjares` (con tilde) |
| Sección Equipo, ficha `/docentes/joaquin-bejares/` | `Joaquín Bejares` (sin tilde) |

Hay 3 apariciones con tilde y 1 sin tilde. **Hay que unificar las cuatro.**
Confirmar con la Escuela cuál es la correcta antes de cambiar: el apellido
puede llevar tilde o no, y no corresponde que lo decidamos nosotros.

---

## 3. Seis personas con rol en el organigrama que no tienen ficha en Equipo

Estas personas aparecen en el organigrama de la Escuela con un rol asignado,
pero **no tienen ficha en la lista de Equipo** de `/escuela/`. Tres de ellas no
aparecen en ninguna parte de la página.

| Persona | Rol | Situación hoy en `/escuela/` |
|---|---|---|
| **Patricia Reyes** | Secretaria Dirección | **No aparece.** Cero menciones en toda la página. |
| **Sandra Orellana** | Secretaria de Estudios | **No aparece.** Cero menciones en toda la página. |
| **Dominique Tetzner** | Coordinación Segundo Ciclo | Aparece solo como profesora dentro del catálogo de cursos. Sin ficha. |
| **Joaquín González** | Mención Interacción Digital | Aparece solo como profesor dentro del catálogo de cursos. Sin ficha. |
| **Jenny Abud** | Docente · ½ jornada | Aparece solo como profesora dentro del catálogo de cursos. Sin ficha. |
| **Paulina Pavez** | Encargada de Labtex | Aparece en la sección **Núcleos** como encargada, pero **no tiene ficha en Equipo**. |

**Qué hacer:** crear la ficha `/docentes/<slug>/` de cada una y sumarla a la
lista de Equipo, con el cargo de la columna "Rol".

**Nota sobre el alcance de la lista:** la lista se titula "Equipo docente" pero
ya incluye cargos no docentes (Pedro Silva como Director, Laura González como
Secretaria de Estudios). Por lo tanto Patricia Reyes y Sandra Orellana
corresponden y su ausencia no se explica por el título de la sección.

---

## 4. Falta el coordinador de una de las cuatro menciones

En la lista de Equipo, tres de las cuatro menciones muestran su coordinador:

- Diseño Gráfico → Guisela Mendoza ✔
- Diseño Industrial → Sebastián Rodríguez ✔
- Diseño Textil e Indumentaria → Paulina Romero ✔
- **Diseño de Interacción → nadie** ✘

Corresponde a **Joaquín González** (ver punto 3). Al crear su ficha, el cargo
debe ser `Coordinador de mención Diseño de Interacción`, con la misma fórmula
que usan las otras tres.

---

## 5. Falta un núcleo

La sección **Núcleos** publica 7: LID, Lab 360, Lab OTF, Centro Editorial,
LINC, Labtex y Lab Biomateriales.

**No está el Pañol Digital**, que sí figura entre los núcleos de la Escuela.

**Antes de agregarlo, confirmar con la Escuela**, porque nuestros propios
materiales no son consistentes en este punto y no queremos que publiquen un
dato que después haya que deshacer. Lo que necesitamos de ustedes es que nos
digan si pueden agregarlo; la lista definitiva la confirma la Escuela.

---

## 6. Una grafía a confirmar antes de tocar nada

**Angelo García / Angello García Bassi.** El sitio publica `Angello` (con doble
L) de forma consistente en sus 4 apariciones. Nuestros materiales dicen
`Angelo` (con una L).

**No lo cambien todavía.** Es probable que el correcto sea el de ustedes y el
equivocado el nuestro. Lo vamos a confirmar con la persona y les avisamos. Lo
dejamos anotado para que quede registrado que lo detectamos y no se pierda.

---

## 7. Mover el filtro de mención al pop-up del curso

Este es un cambio de disposición, no de datos, y es el único que afecta a la
malla.

**Hoy**, en `/escuela/#malla`, las etiquetas de mención son una fila propia
sobre la grilla, encima de la fila de categorías:

```
Malla Curricular · Diseño UDP            Malla · 10 semestres · 3 ciclos
[Plan Completo] [Gráfico] [Industrial] [Interacción] [Textil] [+ Doble]   ← esta fila
[Interdisciplinar FAAD] [Talleres y Labs] [Historia, Teoría] … (9)
Ciclo Inicial · Ciclo Licenciatura · Ciclo Profesional
(grilla de 48 celdas)
```

**Debe quedar así:** esa fila sale de la cabecera de la malla y pasa a la
**navegación del pop-up** que se abre al hacer clic en un curso, como barra
superior del pop-up, sobre el contenido de la ficha.

```
Malla Curricular · Diseño UDP            Malla · 10 semestres · 3 ciclos
[Interdisciplinar FAAD] [Talleres y Labs] [Historia, Teoría] … (9)
Ciclo Inicial · Ciclo Licenciatura · Ciclo Profesional
(grilla de 48 celdas)

   ┌─ pop-up del curso ──────────────────────────────────┐
   │ Diseño UDP · Malla 2026          Taller III…    ✕   │
   ├─────────────────────────────────────────────────────┤
   │ [Plan Completo] [Gráfico] [Industrial]              │ ← aquí
   │ [Interacción] [Textil] [+ Doble Mención]            │
   ├─────────────────────────────────────────────────────┤
   │ (ficha del curso)                                   │
   └─────────────────────────────────────────────────────┘
```

**Precisiones:**

- Los botones son **los mismos**: mismo texto, mismo orden, mismo aspecto,
  mismo comportamiento. No se rediseñan ni se renombran.
- La fila de **categorías** (Interdisciplinar FAAD, Talleres y Laboratorios, …)
  **se queda donde está**, sobre la grilla. Solo se mueve la de menciones.
- "+ Doble Mención" se mueve junto con el resto.
- La cabecera de la malla queda con una fila menos.

El cambio ya está hecho en el repositorio y se puede ver funcionando ahí; lo
que falta es replicarlo en WordPress.

---

## 8. Resubir el organigrama embebido: los docentes ahora enlazan a su ficha

Cambio de **comportamiento** del diagrama, no de contenido. Afecta solo al
archivo del organigrama que está embebido en `/escuela/`.

- **Dónde:** el archivo subido en
  `/cms/wp-content/uploads/.../diagrama-03-equipo-1.html` (el que se embebe en
  `/escuela/`).
- **Qué hace ahora** (en el repositorio, `cursos/diagrama-03-equipo.html`): al
  hacer clic en una persona del organigrama —su punto, su círculo o su nombre en
  el listado de la derecha— se abre su ficha `/docentes/<slug>/` en una pestaña
  nueva. Además, al pasar el cursor por un nombre del listado se enciende **solo
  su punto** (antes encendía también sus ramos y atenuaba la lista).
- **A quiénes enlaza:** a las **57 personas del organigrama que hoy tienen ficha
  publicada** en `/docentes/`. Las personas sin ficha no enlazan (no pasa nada al
  hacer clic). Es decir, las 6 fichas del punto 3 y, en general, quien no tenga
  ficha, quedan sin enlace hasta que exista la ficha.
- **Qué hacer:** reemplazar el archivo embebido por la versión actual del
  repositorio, manteniendo el mismo empaquetado que ya usan (fuentes y retratos
  incrustados). No hay que tocar nada más de WordPress.
- **Ojo con los slugs:** los enlaces usan el slug **tal como existe hoy** en el
  sitio (por ejemplo `manuel-cordoba` y `angello-garcia-bassi`). Si al resolver
  los puntos 1, 3 o 6 cambia el slug de alguna ficha, hay que actualizar también
  el enlace en el diagrama para que no quede roto; avísennos y lo regeneramos.
- **Cómo comprobarlo:** en `/escuela/`, abrir el organigrama y hacer clic en una
  persona con ficha (p. ej. Aarón Montoya) → debe abrir
  `/docentes/aaron-montoya-moraga/` en una pestaña nueva.

---

## Resumen para priorizar

| # | Cambio | Esfuerzo | ¿Necesita confirmación previa? |
|---|---|---|---|
| 1.1 | `Académica` → `Académico` | 1 minuto | No |
| 1.2 | Separar cargo y asignatura de Antonieta Aguayo | 2 minutos | No |
| 2 | Unificar Bejares / Béjares | 5 minutos | Sí, la tilde |
| 3 | Crear 6 fichas faltantes | — | No |
| 4 | Cargo de coordinación de Interacción Digital | — | No, sale del punto 3 |
| 5 | Agregar Pañol Digital a Núcleos | — | Sí, la Escuela confirma |
| 6 | Angelo / Angello | — | Sí, no tocar aún |
| 7 | Mover el filtro de mención al pop-up | — | No |
| 8 | Resubir el organigrama (ahora enlaza a las fichas) | — | No |

Los puntos **1.1, 1.2, 3, 4, 7 y 8 se pueden hacer de inmediato**, sin esperar
respuesta de nadie: 8 cambios en 8 fichas, el traslado del filtro y la resubida
del organigrama.

---

## Cómo verificamos esto

Para que no quede como apreciación: descargamos `https://diseno.udp.cl/escuela/`
y la comparamos de forma automática contra el repositorio, campo por campo.

- La malla se comparó contra el bloque JSON `id="malla-cursos"` de la propia
  página: 48 celdas, 6 campos cada una.
- El organigrama se comparó contra el archivo subido en
  `/cms/wp-content/uploads/2026/12/`, descontando el empaquetado en base64.
- El equipo se comparó contra los datos del organigrama, emparejando por
  nombre y primer apellido.
- Los enlaces del organigrama (punto 8) se armaron con los slugs reales de
  `/escuela/` y se verificaron uno por uno: las 57 fichas responden 200 y el
  clic abre la URL correcta.

Cuando apliquen los cambios, repetimos la comparación y confirmamos.
