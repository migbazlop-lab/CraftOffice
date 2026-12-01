# Las apps de CraftOffice

*Datos tomados del README de cada app el 1 de diciembre de 2026. Todas están en `apps/<nombre>/`, escritas en Rust, con licencia MIT o Apache-2.0. Funcionan en macOS, Windows y Linux (casi todas también en FreeBSD y en el navegador mediante WebAssembly) y todas se pueden controlar por línea de comandos (`<app>-cli`) y por agentes de IA (MCP).*

**Estado** (según cada proyecto): 🟢 avanzada («joven y avanzando rápido») · 🟡 alfa (funciona, con huecos) · 🔴 desarrollo temprano

## Ofimática

| App | Versión | Estado | Equivale a | Para qué sirve | Formatos |
|---|---|---|---|---|---|
| **WordCraft** | 0.18 | 🟡 | Word | Procesador de textos: cinta de opciones, estilos, tablas, control de cambios, comentarios, índices, notas al pie, citas (APA, MLA, Chicago, IEEE) y combinación de correspondencia | `.docx`; abre también `.odt` y `.doc`; exporta a PDF |
| **GridCraft** | 0.20 | 🟡 | Excel | Hoja de cálculo: más de 500 funciones (con LET y LAMBDA), tablas dinámicas, 17 tipos de gráfico, formato condicional y minigráficos | `.xlsx`; abre `.xls`; exporta a PDF |
| **DeckCraft** | 0.20 | 🟡 | PowerPoint | Presentaciones: temas, patrones, más de 150 formas, tablas, gráficos, transiciones, animaciones y modo presentación | `.pptx`; abre `.ppt`, `.pps` y `.pot` |
| **PdfCraft** | 0.23 | 🟡 | Acrobat | Leer, buscar, organizar, unir, dividir y proteger PDF; formularios, capas y comentarios | `.pdf` |

## Imagen y diseño

| App | Versión | Estado | Equivale a | Para qué sirve | Formatos |
|---|---|---|---|---|---|
| **PhotoCraft** | 0.23 | 🟡 | Photoshop | Retoque por capas: máscaras, capas de ajuste, estilos de capa, texto, vectores y pinceles; usa la GPU | `.psd` real (abrir y guardar) |
| **LightCraft** | 0.22 | 🟢 | Lightroom | Biblioteca de fotos y revelado RAW no destructivo: color, máscaras y ajustes preestablecidos | RAW, DNG |
| **VectorCraft** | 0.25 | 🟡 | Illustrator | Ilustración vectorial: pluma Bézier, Buscatrazos, malla de degradado, cuadrícula de perspectiva, 3D por revolución, varias mesas de trabajo y acotaciones | `.vectorcraft`, SVG, PDF |
| **DesignCraft** | 0.22 | 🟡 | InDesign | Maquetación de revistas y folletos: texto enlazado entre columnas, páginas maestras, ceñido de texto y muestras CMYK | PDF |
| **FigCraft** | 0.19 | 🟡 | Figma | Diseño de interfaces y prototipos: auto layout, componentes y variantes, variables (modo claro y oscuro) y flujos interactivos. Sin cuenta y sin conexión | `.figcraft`; SVG, PNG, JPG, WebP y PDF |

## Vídeo, animación y audio

| App | Versión | Estado | Equivale a | Para qué sirve | Formatos |
|---|---|---|---|---|---|
| **FilmCraft** | 0.21 | 🟢 | Premiere / DaVinci | Edición de vídeo no lineal: monitores, línea de tiempo multipista, todos los recortes, etalonaje, efectos, audio y subtítulos. Códecs propios | H.264, HEVC, ProRes y AAC; importa secuencias en XML de FCP7 |
| **EffectCraft** | 0.26 | 🟢 | After Effects | Motion graphics y composición: capas, fotogramas clave, 308 efectos, expresiones, cámaras y luces 3D, cola de render | MP4, Lottie |
| **AniCraft** | 0.3 | 🟡 | Animate | Animación vectorial 2D: línea de tiempo, interpolaciones clásicas y de forma, papel cebolla y símbolos | Abre `.fla`; exporta GIF |
| **SoundCraft** | 0.21 | 🔴 pre-alfa | Pro Tools | Estación de audio digital: edición multipista, mezclador con plugins y envíos, automatización, MIDI con sintetizadores y grabación | WAV, MIDI |

## 3D, técnico y fabricación

| App | Versión | Estado | Equivale a | Para qué sirve | Formatos |
|---|---|---|---|---|---|
| **CADCraft** | 0.21 | 🔴 temprana | AutoCAD | Dibujo técnico 2D y 3D: línea de comandos al estilo AutoCAD (`L`, `@5<45`), referencias a objetos, capas, cotas, sombreados, bloques y presentaciones; trazado a PDF | `.dxf`, `.dwg` |
| **TextureCraft** | 0.6 | 🔴 temprana | Substance Painter | Pintar materiales PBR sobre modelos 3D por capas, generar mapas de la malla en la GPU y exportar texturas para motores de juego | `.glb` |
| **MaterialCraft** | 0.4 | 🔴 temprana | Substance Designer | Materiales procedurales con nodos (madera, roca, musgo…), con vista previa en 2D y 3D | Mapas de textura |
| **StencilCraft** | 0.1 | 🔴 muy temprana | Silhouette Studio / LightBurn | Preparar diseños para cortadoras láser, de vinilo o de cuchilla: compensación del corte, mosaico con marcas de registro y copias en serie. Sin `--device`, el CLI solo simula el corte | Proyecto propio, SVG |

## Por dónde empezar

- **Para clase y para el día a día:** WordCraft, GridCraft, DeckCraft y PdfCraft. Para trabajos importantes, guarda una copia en LibreOffice u Office.
- **Las más maduras:** FilmCraft, EffectCraft y LightCraft. EffectCraft se describe incluso como «ya usable».
- **Dibujo Técnico:** CADCraft promete, pero está en fase temprana. De momento, LibreCAD o QCAD son más fiables.

Para compilar y ejecutar cualquiera, consulta el [README principal](../README.md#compilar-y-ejecutar).
