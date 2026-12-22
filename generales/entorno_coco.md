# Entorno de CoCo

CoCo trabaja en Snowsight, desde el portátil corporativo. Su equivalente en Claude Code es
`entorno_claude.md` de `~/.claude/rules/generales/`. Cada conversación tiene un contenedor
propio con terminal (Node, npm, Python) y acceso al registro de npm.

## Qué se puede y qué no

| Tarea | Aquí |
|---|---|
| Leer y editar ficheros de los workspaces | Sí (otros workspaces, con `cortex ws`: ver `AGENTS.md`) |
| Consultar Snowflake con SQL | Sí, con el rol de la conversación |
| Lint, formato, tipos y pruebas unitarias | Sí, en una copia en `/tmp`. El contenedor tiene `/snowflake/session/token`: una app de App Runtime puede creerse desplegada al ejecutar las pruebas, así que las pruebas bloquean las conexiones a Snowflake. vitest se ejecuta con `--maxWorkers=2` |
| Pruebas de interfaz (Playwright) y capturas | Por comprobar con las apps: el contenedor tiene Chromium en `/usr/bin/chromium` (la descarga de navegadores de Playwright está bloqueada). Edge y WebKit, no: se anotan como pendientes en el fichero de la iteración |
| Pruebas de carga contra la app desplegada | No: el contenedor no llega a la URL de la app (lo bloquea su proxy de salida). Se anotan como pendientes en el fichero de la iteración |
| Desplegar una app | No: se despliega con el script de cada repositorio y el usuario de servicio de la app |
| Commit, push y pull | No: los hace el usuario desde el panel Git (`generales/git.md`) |
| Recordar algo entre conversaciones | No: lo que deba perdurar va a un fichero versionado (reglas, iteración o pendientes) |

## El usuario no tiene terminal

En el portátil corporativo no hay Node ni terminal, y Snowsight no da una al usuario. Todo lo que se
ejecuta en una terminal (formato, lint, ortografía, tipos, pruebas, lint del SQL, instalaciones) lo
ejecuta CoCo en el contenedor de la conversación. Nunca se le pide al usuario que ejecute un comando
de terminal: se le ofrece ejecutarlo, o se ejecuta directamente si forma parte de la tarea.

## Rol de la conversación

- El SQL de CoCo se ejecuta con el rol activo de Snowsight cuando se abrió la conversación, no con
  el de una hoja SQL. Cambiar de rol después no afecta a una conversación abierta.
- Antes de una consulta que dependa del rol, comprueba `SELECT CURRENT_ROLE(),
  CURRENT_WAREHOUSE()`. Si es un rol de administración y la tarea no lo necesita, avisa al usuario
  antes de seguir.

## Ficheros temporales

- Todo lo instalado o generado en el contenedor (`/tmp`, `node_modules`, entornos virtuales) dura
  solo la conversación. En cada conversación se vuelve a instalar.
- Si el contenedor se queda sin memoria, se reinicia y borra `/tmp`. Por eso vitest se ejecuta con
  `--maxWorkers=2`.
- Nunca se instala nada dentro de `/workspace`.

## Instalaciones

- Cualquier instalación, solo en `/tmp`. Indica dónde va y por qué.
- Comprueba antes que no rompe lo ya instalado y parte de la última versión publicada; si no es
  compatible, la más reciente que lo sea, indicando cuál y por qué.
