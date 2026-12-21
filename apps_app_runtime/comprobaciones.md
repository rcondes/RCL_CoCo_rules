# Comprobaciones (lint y pruebas)

## Dónde

Siempre en una copia en `/tmp`, nunca dentro del workspace, para no llenarlo de `node_modules`:

1. Copia la carpeta de la app a `/tmp/<app>` sin `node_modules`.
2. En esa copia, ejecuta `npm ci`.
3. Ejecuta, por orden: `npm run format:check`, `npm run lint`, `npm run spell`,
   `npm run typecheck` y `npm test`. Si la app tiene `lint:sql`, también `npm run lint:sql`, con la
   versión de `sqlfluff` que indique su `AGENTS.md`, instalada en un entorno virtual en `/tmp/venv`.
4. Indica el resultado de cada comando y, si alguno falla, las últimas líneas de su salida.

Si un cambio necesita corregir el formato, corrígelo en el workspace, no en la copia.

## Cuándo

- Agrupa los cambios antes de probar.
- Mientras se desarrolla, solo las pruebas afectadas.
- Al terminar cada hito y antes de cada PR, CoCo ejecuta la batería completa sin esperar a que se le
  pida e indica el resultado de cada comando.
- Antes de cerrar una iteración, la batería completa es obligatoria: la iteración no se cierra con
  ningún comando en rojo ni con pruebas de interfaz pendientes de pasar.

## Lo que no se ejecuta aquí

- Pruebas de interfaz (Playwright), capturas y pruebas de carga. Se anotan como pendientes en el
  fichero de la iteración, con el navegador que requieren (Chromium con móvil y tableta en cada
  batería completa; Edge, una vez por iteración, antes de la última PR y antes de desplegar).
- Una prueba de interfaz que escribas aquí no se puede ejecutar: copia cada expectativa (foco,
  textos, qué conserva el formulario tras «Nueva operación») de una prueba existente que compruebe
  lo mismo, sin deducirla, y márcala «sin ejecutar» en el fichero de la iteración.
