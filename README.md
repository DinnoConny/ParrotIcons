<p align="center">
  <img src="logo.png" width="104" height="104" alt="Logotipo de ParrotIcons">
</p>

<h1 align="center">ParrotIcons</h1>

<p align="center">
  Identifica archivos y carpetas de un vistazo en el listado y el árbol lateral de GitHub.
</p>

<p align="center">
  <a href="#instalación">Instalación</a> ·
  <a href="docs/catalogo.png">Catálogo de iconos</a> ·
  <a href="docs/README.md">Guía de desarrollo</a> ·
  <a href="CHANGELOG.md">Historial</a> ·
  <a href="LICENSE">Licencia MIT</a>
</p>

![ParrotIcons en Firefox. El árbol lateral y el listado de Cabal muestran iconos para carpetas, documentación, licencias y archivos Haskell.](docs/github.png)

ParrotIcons reconoce **358 patrones de nombres y extensiones** y los representa con **68 iconos vectoriales**. Por ejemplo, tres archivos Markdown pueden tener funciones distintas. Verás un libro junto a `README.md`, un reloj de historial junto a `CHANGELOG.md` y un escudo junto a `SECURITY.md`.

Los iconos se dibujan sobre una cuadrícula de 16 píxeles. Funcionan con los temas claro y oscuro de GitHub, respetan la preferencia de movimiento reducido y dejan visibles los iconos originales en modo de colores forzados.

## Instalación

La versión **0.3.0** se instala localmente. El repositorio contiene el código fuente en Haskell. Para generar la extensión necesitas GHC con `runghc`. El proyecto se ha probado con GHC 9.6.7 y solo usa paquetes incluidos con el compilador.

```sh
git clone https://github.com/DinnoConny/ParrotIcons.git
cd ParrotIcons
runghc Main.hs
```

Al terminar, la carpeta `extension/` contendrá `manifest.json` e `icons.css`. Si ya tienes esos dos archivos, puedes ir directamente a las instrucciones de tu navegador.

### Firefox

1. Escribe `about:debugging#/runtime/this-firefox` en la barra de direcciones.
2. Pulsa **Cargar complemento temporal** y selecciona `extension/manifest.json`.
3. Abre [el directorio de Cabal en GitHub](https://github.com/haskell/cabal/tree/master/Cabal) o recarga la pestaña. Busca el libro junto a `README.md` y el símbolo de Haskell junto a `Setup.hs`.

> **Instalación temporal.** Firefox retira el complemento al reiniciarse. Para volver a cargarlo, repite los dos primeros pasos. Solo necesitas regenerar los archivos cuando cambie el código.

### Edge y Chrome

1. Abre `edge://extensions` o `chrome://extensions` y activa el **Modo de desarrollador**.
2. Elige la opción para cargar una extensión sin empaquetar y selecciona la carpeta `extension/` completa.
3. Recarga las pestañas de GitHub que ya estaban abiertas.

La versión 0.3.0 se verificó en Firefox con un repositorio real y en Edge con pruebas locales. La prueba en Chrome sigue pendiente.

## Cómo funciona

[El catálogo](Icons.hs) relaciona cada nombre o sufijo con un dibujo. Los nombres exactos tienen prioridad sobre los sufijos. Los archivos y carpetas sin una coincidencia específica reciben un icono de reserva.

[El generador en Haskell](Main.hs) crea una extensión Manifest V3 que aplica una hoja de estilos en `https://github.com/*`. Los SVG están integrados en esa hoja. El navegador actualiza los iconos al navegar entre carpetas sin ejecutar JavaScript de la extensión.

**Privacidad.** ParrotIcons no consulta la API de GitHub, no envía datos, no almacena el historial de navegación y no descarga iconos de servidores externos.

## Desarrollo y contribuciones

Para comprobar las reglas y generar una galería local, ejecuta desde la raíz del proyecto lo siguiente.

```sh
runghc -Wall Test.hs
runghc -Wall Gallery.hs
```

Abre `docs/catalogo.html` para comparar cada dibujo a 16 y 32 píxeles sobre ambos fondos. Pasa el cursor por un icono para ver los nombres que reconoce.

La [guía de desarrollo](docs/README.md) explica cómo añadir iconos y revisar su legibilidad. Si encuentras una clasificación incorrecta, [abre una incidencia](https://github.com/DinnoConny/ParrotIcons/issues) con el nombre del archivo, la vista afectada y el navegador. Evita incluir información privada del repositorio.

## Licencia

[MIT](LICENSE) · © 2027 DinnoConny. Las marcas representadas pertenecen a sus respectivos titulares.
