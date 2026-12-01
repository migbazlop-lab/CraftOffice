# CraftOffice

Mi versión personal de las apps de ofimática de **ArtCraft** (las *Crafting Apps*): software libre escrito en Rust, nativo y sin telemetría.

| Carpeta | App | Equivalente | Original |
|---|---|---|---|
| `apps/wordcraft` | WordCraft | Word | [storytold/wordcraft](https://github.com/storytold/wordcraft) |
| `apps/gridcraft` | GridCraft | Excel | [storytold/gridcraft](https://github.com/storytold/gridcraft) |
| `apps/deckcraft` | DeckCraft | PowerPoint | [storytold/deckcraft](https://github.com/storytold/deckcraft) |

> ⚠️ Son apps en **fase alfa**: pueden fallar o perder datos. Trabaja siempre con copias de tus archivos (la carpeta `pruebas/` está ignorada por git).

Más contexto sobre el proyecto, las licencias y la seguridad en **[docs/artcraft.md](docs/artcraft.md)**.

## Estructura

```
CraftOffice/
├── apps/                    # Código de las apps (git subtree de storytold/*)
├── docs/artcraft.md         # Qué es ArtCraft, licencias y precauciones
├── scripts/actualizar-apps.sh
├── MODIFICACIONES.md        # Registro de los cambios que hagas en apps/
├── .env.example             # Plantilla de claves (copia como .env)
└── .gitignore
```

## Compilar y ejecutar

Necesitas Rust **1.95 o posterior** (<https://rustup.rs>). En Linux hacen falta además las bibliotecas de desarrollo de ventanas/GPU (en Debian/Ubuntu: `libxkbcommon-dev libwayland-dev libgtk-3-dev`).

Cada app es un *workspace* de Cargo independiente:

```bash
cd apps/wordcraft          # o gridcraft / deckcraft
cargo run --release -p wordcraft        # app de escritorio
cargo run --release -p wordcraft-cli -- --help   # línea de comandos
```

La primera compilación tarda varios minutos. Las instrucciones completas (versión web, fuentes, diccionarios) están en el `README.md` de cada app.

## Traer actualizaciones del original

Las apps están integradas con `git subtree --squash`, así que puedes modificarlas libremente y seguir recibiendo las novedades:

```bash
git commit -am "Mis cambios"          # el árbol tiene que estar limpio
scripts/actualizar-apps.sh             # todas
scripts/actualizar-apps.sh gridcraft   # solo una
```

Si un cambio tuyo choca con uno del original, git marcará el conflicto para que lo resuelvas.

## Añadir otra app

Por ejemplo, CADCraft:

```bash
git subtree add --prefix=apps/cadcraft https://github.com/storytold/cadcraft.git main --squash
```

y añade `cadcraft` a la lista de `scripts/actualizar-apps.sh`.

## Licencia

- El código de `apps/` es del **ArtCraft Team** y sus colaboradores, con licencia **MIT o Apache-2.0** (a elegir). Cada app conserva sus `LICENSE-MIT`, `LICENSE-APACHE`, `NOTICE` y `ATTRIBUTION.md`: **no los borres**.
- El nombre y los logotipos de **ArtCraft** son marcas registradas y **no** son libres. Si publicas una versión modificada, usa otro nombre y otro logotipo.
- Si redistribuyes tus cambios, apúntalos en `MODIFICACIONES.md`.
