# CraftOffice

Mi copia personal de las **Crafting Apps de ArtCraft** para modificarlas a mi gusto. Son software libre escrito desde cero en Rust, nativo (sin Electron), local y sin telemetría.

> ⚠️ Son apps en **fase alfa**: pueden fallar o perder datos. Trabaja siempre con copias de tus archivos (la carpeta `pruebas/` está ignorada por git).

Ficha de cada app (funciones, formatos y estado): **[docs/apps.md](docs/apps.md)**. Contexto sobre el proyecto, las licencias y la seguridad: **[docs/artcraft.md](docs/artcraft.md)**.

## Las apps (17)

| Carpeta | Para qué sirve | Equivalente aproximado |
|---|---|---|
| **Ofimática** | | |
| `apps/wordcraft` | Procesador de textos | Word |
| `apps/gridcraft` | Hoja de cálculo | Excel |
| `apps/deckcraft` | Presentaciones | PowerPoint |
| `apps/pdfcraft` | Lector y editor de PDF | Acrobat |
| **Imagen y diseño** | | |
| `apps/photocraft` | Editor de fotos por capas | Photoshop |
| `apps/lightcraft` | Revelado no destructivo | Lightroom |
| `apps/vectorcraft` | Dibujo vectorial | Illustrator |
| `apps/designcraft` | Maquetación de páginas | InDesign |
| `apps/figcraft` | Diseño de interfaces y prototipos | Figma |
| **Vídeo, animación y audio** | | |
| `apps/filmcraft` | Editor de vídeo no lineal | Premiere |
| `apps/effectcraft` | Motion graphics y composición | After Effects |
| `apps/anicraft` | Animación 2D | Animate / Toon Boom |
| `apps/soundcraft` | Estación de audio digital (DAW) | Audition / Logic |
| **3D, técnico y fabricación** | | |
| `apps/cadcraft` | Dibujo técnico y CAD | AutoCAD |
| `apps/texturecraft` | Pintura de texturas 3D | Substance Painter |
| `apps/materialcraft` | Materiales procedurales con nodos | Substance Designer |
| `apps/stencilcraft` | Preparación de cortes (láser, vinilo, cuchilla) | Silhouette Studio — *muy temprana* |

Todas proceden de [github.com/storytold](https://github.com/storytold) y tienen licencia **MIT o Apache-2.0**.

### Lo que no está incluido (y por qué)

| Repositorio | Qué es | Motivo |
|---|---|---|
| `storytold/artcraft` | ArtCraft Studio (IA para imagen y vídeo) | Ocupa ~1,3 GB e incluye sonidos de Nintendo y *memes* que no son libres |
| `storytold/tokencraft` | Pasarela de servidor para proveedores de IA | No es una app de escritorio y su licencia es **AGPL-3.0** |
| `storytold/autocraft` | Herramienta para mantener repositorios de GitHub con IA | No es una app creativa |

Si las quieres, se pueden añadir igual que el resto (ver *Añadir otra app*).

## Estructura

```
CraftOffice/
├── apps/<app>/              # Código de cada app (git subtree de storytold/<app>)
├── docs/artcraft.md         # Qué es ArtCraft, licencias y precauciones
├── scripts/actualizar-apps.sh
├── MODIFICACIONES.md        # Registro de los cambios que hagas en apps/
├── .env.example             # Plantilla de claves (copia como .env)
└── .gitignore
```

## Compilar y ejecutar

Necesitas Rust **1.95 o posterior** (<https://rustup.rs>). En Linux hacen falta además las bibliotecas de desarrollo de ventanas y GPU (en Debian/Ubuntu: `libxkbcommon-dev libwayland-dev libgtk-3-dev`).

Cada app es un *workspace* de Cargo independiente:

```bash
cd apps/wordcraft
cargo run --release -p wordcraft                  # app de escritorio
cargo run --release -p wordcraft-cli -- --help    # línea de comandos
```

Lo mismo vale para las demás cambiando el nombre. La excepción es AniCraft, que se lanza solo con `cargo run --release` dentro de `apps/anicraft`. La primera compilación de cada app tarda varios minutos y su carpeta `target/` puede ocupar varios GB. Las instrucciones completas (versión web, fuentes, diccionarios) están en el `README.md` de cada app.

## Traer actualizaciones del original

Las apps están integradas con `git subtree --squash`: puedes modificarlas libremente y seguir recibiendo las novedades.

```bash
git commit -am "Mis cambios"                 # el árbol tiene que estar limpio
scripts/actualizar-apps.sh                    # todas
scripts/actualizar-apps.sh gridcraft cadcraft # solo esas
```

El script solo descarga el último commit de cada app, no todo su historial. Si un cambio tuyo choca con uno del original, git marcará el conflicto para que lo resuelvas.

## Añadir otra app

```bash
git fetch --depth 1 https://github.com/storytold/<app>.git main
git subtree add --prefix=apps/<app> FETCH_HEAD --squash
```

El script de actualización la detectará automáticamente.

## Licencia

- El código de `apps/` es del **ArtCraft Team** y sus colaboradores, con licencia **MIT o Apache-2.0** (a elegir). Cada app conserva sus `LICENSE-MIT`, `LICENSE-APACHE`, `NOTICE` y `ATTRIBUTION.md`: **no los borres**.
- El nombre y los logotipos de **ArtCraft** son marcas registradas y **no** son libres. Si publicas una versión modificada, usa otro nombre y otro logotipo.
- Si redistribuyes tus cambios, apúntalos en `MODIFICACIONES.md`.
