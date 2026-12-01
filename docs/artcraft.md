# ArtCraft: resumen revisado

*Revisado el 1 de diciembre de 2026 contra los repositorios oficiales (`github.com/storytold`).*

> **Cambios respecto al resumen original**
>
> - **PrintCraft → PdfCraft.** El editor de PDF (equivalente a Acrobat) se llama *PdfCraft* (`storytold/pdfcraft`).
> - **Faltaba WordCraft**, el procesador de textos (equivalente a Word).
> - **Número de apps:** hoy hay unas **19** apps `*craft`, no 16–17.
> - **Excepción de marca:** el nombre, el logotipo y la marca *ArtCraft* **no** tienen licencia libre (ver §3).
> - **No todo es MIT/Apache:** TokenCraft usa AGPL-3.0.
> - **Los sonidos de Nintendo** están en el repositorio de **ArtCraft Studio** (`storytold/artcraft`), no en las Crafting Apps. Ese repositorio también incluye *memes* de terceros.

---

## 1. ¿Qué es ArtCraft?

Hay varias cosas con ese nombre. La principal es un proyecto de software creativo de código abierto:

- **Crafting Apps**: aplicaciones nativas para edición de imagen, vectores, vídeo, fotografía, PDF, motion graphics, maquetación, ofimática y más.
- **ArtCraft Studio** (`storytold/artcraft`): entorno para crear imagen y vídeo con IA. Compones en 2D o montas escenas en 3D, después eliges qué modelos usar (Flux, Midjourney, Kling…) y puedes usar tus propias claves de API.
- **Otros con el mismo nombre**: una app móvil generadora de imágenes con IA y una plataforma educativa de gráficos por ordenador con sede en Kiev. No tienen relación con este proyecto.

---

## 2. Las Crafting Apps

Colección de aplicaciones **gratuitas y de código abierto**, escritas desde cero en **Rust** (*clean-room*), que se presentan como alternativa a Adobe y a parte de Microsoft Office.

### Las siete primeras (octubre de 2026)

| App | Equivalente aproximado |
|---|---|
| PhotoCraft | Photoshop |
| VectorCraft | Illustrator |
| FilmCraft | Premiere |
| LightCraft | Lightroom |
| PdfCraft | Acrobat |
| EffectCraft | After Effects |
| DesignCraft | InDesign |

### Ampliaciones posteriores (unas 19 apps en diciembre de 2026)

| App | Equivalente aproximado |
|---|---|
| **WordCraft** | Word |
| **GridCraft** | Excel |
| **DeckCraft** | PowerPoint |
| CADCraft | AutoCAD (interesante para Dibujo Técnico) |
| FigCraft | Figma |
| SoundCraft | Estación de audio digital (DAW) |
| AniCraft | Animación 2D |
| TextureCraft | Pintura de texturas 3D |

Además hay otras más recientes (AutoCraft, MaterialCraft, StencilCraft, TokenCraft) y un lanzador común, `craft-launcher`.

### Características

- Funcionan en macOS, Windows y Linux, sin Electron. Varias tienen también versión web, que se compila uno mismo.
- Los archivos se procesan en local, sin pasar por la nube, y no hay telemetría.
- Se pueden controlar por CLI, JSON y **MCP**, así que agentes de IA pueden manejarlas.

### Aviso

Es un proyecto muy reciente. WordCraft y GridCraft se declaran en **fase alfa** y DeckCraft, en «desarrollo temprano». No hay versión web alojada oficialmente. Para usarlas en clase de forma fiable, de momento son más seguras opciones como **LibreCAD, QCAD o GeoGebra** (y LibreOffice para ofimática).

---

## 3. ¿Puedo modificarlas para uso personal?

**Sí.** Tienen doble licencia **MIT o Apache-2.0** (a elegir), de las más permisivas que existen. Lo he comprobado en `LICENSE-MIT`, `LICENSE-APACHE` y `NOTICE` de cada app.

- Puedes modificar el código como quieras, sin pedir permiso y sin tener que publicar los cambios.
- Incluso puedes redistribuir tu versión, también con fines comerciales, siempre que:
  - mantengas el aviso de copyright y el texto de la licencia;
  - con Apache, indiques además qué archivos has cambiado (para eso está `MODIFICACIONES.md`).

**Excepciones:**

1. **Marca ArtCraft.** El nombre, la marca y los logotipos de `docs/brand/` son marcas registradas del ArtCraft Team. No son libres ni están cubiertos por MIT/Apache (`docs/brand/LICENSE-brand.txt`). Solo pueden usarse sin modificar y para identificar la app original. **Si publicas una versión modificada, ponle otro nombre y otro logotipo.**
2. **Material de terceros.** Las fuentes (OFL-1.1), los iconos Lucide (ISC/MIT), los diccionarios, etc. tienen sus propias licencias, listadas en `NOTICE` y `ATTRIBUTION.md`. Todas son libres, pero hay que conservar sus avisos.
3. **TokenCraft** (`storytold/tokencraft`), la pasarela de proveedores de IA, es la única con licencia **AGPL-3.0**. Para uso personal no cambia nada. Pero si publicas una versión modificada, o la ofreces como servicio en red, tienes que compartir su código fuente. No está incluida en este repositorio.
4. **ArtCraft Studio** (no las Crafting Apps) incluye sonidos de juegos de Nintendo y *memes* que **no** son libres. El propio proyecto dice que los irá retirando. Para uso personal no afecta; si algún día lo compartes, quítalos.

*No es asesoramiento legal, pero el caso es sencillo.*

---

## 4. ¿Es seguro subirlo a mi repositorio de GitHub?

**Sí**, con estas precauciones:

1. **Legal:** puedes hacer un fork o una copia, en un repositorio público o privado. No borres `LICENSE-*`, `NOTICE` ni `ATTRIBUTION.md`.
2. **Fuente oficial:** descárgalo solo de la organización **`storytold`** en GitHub, que es la que enlaza **getartcraft.com**. Evita las copias de terceros, como los mirrors en Gitea.
3. **Guardar ≠ ejecutar:** tener el código en el repositorio no conlleva riesgo. Al compilarlo o ejecutarlo, ten en cuenta que es software en fase alfa: puede fallar o perder datos. Trabaja con copias de tus archivos.
4. **Claves de API:** guárdalas en un archivo `.env`, que ya está en `.gitignore`. Nunca las subas al repositorio, sobre todo si es público.
5. **Actualizaciones:** el proyecto cambia a diario. En este repositorio las apps están integradas con `git subtree`, así que puedes traer las novedades con `scripts/actualizar-apps.sh` sin perder tus cambios. Es tan cómodo como un fork y permite tener varias apps en un solo repositorio.

---

## Enlaces

- Web oficial: <https://getartcraft.com>
- Lista de apps: <https://getartcraft.com/apps>
- Código: <https://github.com/storytold>
