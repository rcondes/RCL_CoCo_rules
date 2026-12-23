# Comprobaciones (lint y pruebas)

## Qué

`npm run format:check`, `npm run lint`, `npm run spell`, `npm run typecheck` y `npm test`, por ese
orden; si la app tiene `lint:sql`, también `npm run lint:sql` (con la versión de `sqlfluff` que
indique su `AGENTS.md`). Las pruebas de interfaz (Playwright) y la de carga, con los comandos del
`AGENTS.md` de cada app. Indica el resultado de cada comando y, si alguno falla, las últimas líneas
de su salida.

Las pruebas no se conectan a Snowflake: `tests/setup.ts` hace fallar las conexiones del driver y
no da por buena la sesión de App Runtime (`/snowflake/session/token`).

## Cuándo

- Agrupa los cambios antes de probar.
- Mientras se desarrolla, solo las pruebas afectadas.
- La batería completa, antes de cada PR, sin esperar a que se pida. Las pruebas de interfaz, con
  Chromium (incluidos móvil y tableta) en cada batería completa, y con Edge una vez por iteración,
  antes de la última PR y antes de desplegar.
- Antes de cerrar una iteración, la batería completa es obligatoria: la iteración no se cierra con
  ningún comando en rojo ni con pruebas de interfaz pendientes de pasar.

## Propio de CoCo

- **Dónde:** siempre en una copia en `/tmp`, nunca dentro del workspace, para no llenarlo de
  `node_modules`. Copia la carpeta de la app a `/tmp/<app>` sin `node_modules`, ejecuta `npm ci` y
  después las comprobaciones. `sqlfluff`, en un entorno virtual en `/tmp/venv`. Si un cambio
  necesita corregir el formato, corrígelo en el workspace, no en la copia.
- La batería completa también al terminar cada hito, sin esperar a que se pida.
- **Lo que no se ejecuta aquí:** pruebas de interfaz (Playwright), capturas y pruebas de carga. Se
  anotan como pendientes en el fichero de la iteración, con el navegador que requieren.
- Una prueba de interfaz que escribas aquí no se puede ejecutar: copia cada expectativa (foco,
  textos, qué conserva el formulario tras «Nueva operación») de una prueba existente que compruebe
  lo mismo, sin deducirla, y márcala «sin ejecutar» en el fichero de la iteración.
