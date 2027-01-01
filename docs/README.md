# Desarrollo de ParrotIcons

[Volver a la instalación](../README.md)

## Construcción

Se probó con GHC 9.6.7 y los paquetes incluidos con el compilador. Desde la raíz ejecuta los siguientes comandos.

```console
runghc -Wall Test.hs
runghc -Wall Main.hs
runghc -Wall Gallery.hs
```

[Main.hs](../Main.hs) genera `extension/manifest.json` e `icons.css` en la misma carpeta. Para distribuir una copia local comprime esos dos archivos directamente en la raíz del ZIP. Después de un cambio, vuelve a generar, recarga la extensión y actualiza la pestaña.

## Añadir iconos

[Artwork.hs](../Artwork.hs) define las formas básicas y los pictogramas. [Languages.hs](../Languages.hs) reúne las interpretaciones vectoriales de las marcas. Ambos usan una cuadrícula de 16 unidades. [Icons.hs](../Icons.hs) los agrupa en `catalog`. En archivos, un patrón que empieza por punto coincide con el sufijo. Los demás nombres y los de carpetas se comparan completos, sin distinguir mayúsculas ASCII. Usa caracteres ASCII imprimibles en los dibujos.

[Extension.hs](../Extension.hs) genera selectores sobre las celdas de nombre de GitHub. Los nombres exactos se emiten al final para que `README.md` tenga prioridad sobre `.md`. Los SVG se integran como datos en la hoja de estilos. GitHub conserva sus enlaces y etiquetas accesibles. La extensión carece de almacenamiento y peticiones de red propias.

## Comprobaciones y límites

[Test.hs](../Test.hs) comprueba patrones duplicados, la cobertura de los 358 patrones en las dos vistas, la ausencia de fuentes y la unicidad de los dibujos. Para comprobar el resultado visual, visita la raíz de un repositorio y entra en una carpeta. Repite con la ventana estrecha. En modo de colores forzados se conservan los dibujos originales.

[Gallery.hs](../Gallery.hs) genera la galería local en `docs/catalogo.html`. Cada muestra utiliza los selectores y las imágenes de fondo de la extensión. Los iconos del listado pasan de 16 a 18 px al pasar el cursor si el sistema permite movimiento.

### Criterios de revisión visual

1. Inspecciona cada fila en la [lámina de referencia](catalogo.png). Empieza por los 16 px de GitHub. Usa la vista de 32 px para revisar curvas, uniones y recortes.
2. Compara sobre blanco y gris oscuro. La forma debe distinguirse sin depender solo del color. Deja espacio entre los trazos y evita que se fundan los detalles interiores.
3. Centra el peso visual según la silueta. En las carpetas centra el símbolo sobre el panel frontal. En el reloj conserva el aire entre las agujas y el arco.
4. Compara familias cercanas. Comprueba en particular Swift y Svelte, C y C++, CMake y Makefile. Los contornos deben funcionar sin fuentes instaladas.
5. Antes de reemplazar la captura, contrasta con la [versión anterior](comparacion.png). Confirma el resultado en un repositorio real y abre una subcarpeta para revisar el árbol.

En el árbol lateral se identifica cada ruta mediante el atributo `id` que termina en `-item`. El selector exige que el contenedor sea hijo directo de la fila para que el icono de una carpeta no se propague a las demás. Al abrir un archivo, comprueba que su icono se mantenga en el árbol. Los enlaces simbólicos y los submódulos con símbolos propios se conservan. Si GitHub cambia el marcado, revisa `.react-directory-filename-column`, las clases de los SVG y el atributo `title` del enlace.

## Grafo local

[Graph.hs](../Graph.hs) recorre los módulos de la raíz, sus importaciones locales y las firmas explícitas de una línea. Ejecuta `runghc Graph.hs` y después `graphify export html`. Abre `graphify-out/graph.html` o consulta `graphify path Main.hs Icons.hs`. El grafo describe definiciones e importaciones. No analiza llamadas.
