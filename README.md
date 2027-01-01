# ParrotIcons

Distingue archivos y carpetas en el listado y el árbol lateral de GitHub. Todo el código fuente está escrito en Haskell. El navegador recibe una extensión declarativa sin JavaScript.

![Listado de Cabal en GitHub con los iconos de ParrotIcons](docs/github.png)

## Catálogo 0.3.0

Los 358 patrones cubren 15 familias de carpetas y 51 de archivos. Con los dos iconos de reserva hay 68 diseños. Consulta el [catálogo completo](docs/catalogo.png). Para explorar los nombres compatibles, genera la galería local con `runghc Gallery.hs` y abre `docs/catalogo.html`.

![Comparación a 16 y 32 píxeles](docs/comparacion.png)

## Instalación local

Si acabas de clonar el repositorio, genera primero la extensión con `runghc Main.hs` desde la raíz. Si tienes el ZIP, descomprímelo.

1. Abre `edge://extensions` o `chrome://extensions` y activa el modo de desarrollador.
2. Pulsa **Cargar descomprimida** o **Cargar extensión sin empaquetar**. Elige la carpeta que contiene `manifest.json`, normalmente `extension`.
3. Recarga [el directorio de Cabal](https://github.com/haskell/cabal/tree/master/Cabal). Busca el símbolo de Haskell junto a `Setup.hs` y el libro junto a `README.md`.

Para una prueba temporal en Firefox, abre `about:debugging#/runtime/this-firefox`, elige **Cargar complemento temporal** y selecciona el manifiesto. Si ya cargaste la carpeta, pulsa **Recargar** y actualiza GitHub. Versión 0.3.0 verificada en Firefox con GitHub y en Edge con pruebas locales. Chrome sigue pendiente.

[Desarrollo, pruebas y alcance](docs/README.md)
