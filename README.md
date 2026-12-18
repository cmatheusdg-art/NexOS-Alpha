# NexOS Alpha — kit de construcción de una ISO arrancable

NexOS Alpha es un prototipo de distribución Linux basado en Debian Live. Incluye un escritorio XFCE ligero, una interfaz web de concepto NexOS, utilidades básicas y soporte opcional para aplicaciones Windows mediante Wine.

## Importante
Este paquete **no es todavía una ISO**: contiene el proyecto y el constructor para generar una ISO en una computadora con Debian/Ubuntu y conexión a Internet. No se puede convertir una página HTML por sí sola en un sistema operativo arrancable. El constructor usa Debian Live para crear el medio de arranque.

La primera versión usa XFCE como escritorio real para mantener compatibilidad y estabilidad. La interfaz HTML es una aplicación de demostración que se abre desde el escritorio; todavía no reemplaza al gestor de ventanas ni controla el hardware.

## Requisitos para construir
- PC x86-64 con Debian 12/13 o Ubuntu compatible.
- Conexión a Internet.
- 25 GB libres aproximadamente.
- USB de 8 GB o más para probar la ISO.
- Ejecutar la construcción desde una máquina Linux, no desde Android.

## Construcción
1. Extrae esta carpeta en Debian/Ubuntu.
2. Abre una terminal dentro de `NexOS_Alpha`.
3. Ejecuta:

   ```bash
   sudo bash scripts/build-iso.sh
   ```

4. Al terminar, la ISO estará en `output/`.
5. Abre Rufus en Windows, selecciona la ISO y tu pendrive. Rufus borrará el contenido del USB.
6. Arranca desde el USB usando el menú de arranque de tu PC. Prueba primero el modo Live; no instales sobre tu disco hasta hacer copia de seguridad.

## Sobre compatibilidad
- Chrome: el hook intenta instalar Google Chrome Stable desde el paquete oficial de Google durante la construcción.
- `.exe`: Wine permite ejecutar algunos programas Windows, pero no todos; juegos y programas con controladores o DRM pueden no funcionar.
- Aplicaciones Linux: APT y Flatpak.
- Wi-Fi, Bluetooth, batería y brillo: dependen del hardware y de los controladores disponibles.

## Estado Alpha
- ISO Live UEFI/BIOS: configurada por Debian Live.
- Escritorio XFCE: real.
- NexOS UI: prototipo HTML/CSS/JS.
- Instalador gráfico: Calamares no está incluido todavía. Para la primera prueba usa el entorno Live; la instalación permanente requiere un instalador compatible que se añadirá en una siguiente versión.
- Actualizaciones y configuración de energía: se usan herramientas Linux estándar; la interfaz conceptual aún no está conectada a todas ellas.

## Aviso
No uses esta versión para instalar sobre una computadora que contenga archivos importantes. Haz primero una copia de seguridad y prueba la ISO en modo Live o en una máquina virtual.


## Construir desde Windows usando GitHub Actions (sin instalar Linux)
1. Crea una cuenta en GitHub si todavía no tienes una.
2. Crea un repositorio nuevo llamado `NexOS-Alpha`.
3. Sube al repositorio el contenido de esta carpeta, incluyendo la carpeta oculta `.github`.
4. En el repositorio abre la pestaña **Actions**.
5. Selecciona **Build NexOS Alpha ISO** y pulsa **Run workflow**.
6. Espera a que termine el trabajo. Si falla, abre el registro del trabajo para ver el error.
7. En la parte inferior de la ejecución, descarga el artefacto `NexOS-Alpha-amd64-ISO`. Dentro estará la ISO, si la compilación terminó correctamente.
8. En Windows abre Rufus, selecciona esa ISO y el pendrive. Se borrará todo el contenido del pendrive.

No cierres ni borres el repositorio mientras se compila. GitHub puede pedir que confirmes permisos o condiciones. El archivo de flujo automatiza la compilación; no garantiza que todos los equipos tengan controladores compatibles.
