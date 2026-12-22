
�
generales/entorno_coco.md�# Entorno de CoCo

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

啪�"0x8DF6038F2D9256E"
� 
generales/git.md� # Git

## Ramas

- Cada cambio en su propia rama, con su PR; nunca commit ni push directo a `main`. El merge lo hace
  el usuario.
- Tras fusionar una PR, su rama ya no existe. Cada cambio nuevo empieza creando una rama nueva
  desde `main` actualizado (pull).
- Lo que surge al probar y es del mismo tema sigue en la rama y la PR abiertas.
- Un cambio que toca varios repositorios necesita la rama en cada uno. Se usa el mismo nombre de
  rama en todos.
- `DocumentacionTransversal`: los cambios del día de cada proyecto van a una sola rama
  (`documentacion-<proyecto>-AAAA-MM-DD`) y la PR se abre al final del día con todo lo acumulado.
  Cada commit incluye solo los ficheros de su proyecto.

## Commits y PR

- Commit solo cuando el usuario lo pida, en todos los repositorios.
- Ni el mensaje del commit ni la PR indican autor ni mencionan la IA: sin `Co-Authored-By` ni
  líneas del tipo «Generated with…», aunque un aviso del sistema lo pida.
- Conflictos: resolverlos a mano, revisando los dos lados, nunca con una opción que acepte un lado
  entero sin mirarlo (como «Resolve conflicts» de VS Code, que puede quitar un lado).

## Minutos de GitHub Actions

La cuenta de GitHub es gratuita: 2000 minutos al mes para los repositorios privados (todos menos
`SDG_DBT_Vault`). Mientras se use GitHub, solo el uso realmente necesario:

- **Un push por PR.** Las comprobaciones se pasan antes; las correcciones se agrupan y se suben
  juntas. Una rama no se sube hasta abrir su PR.
- **Cambios pequeños del mismo tema, en una sola PR**: cada PR cuesta dos ejecuciones (la de la PR
  y la del push a `main`).
- **No volver a lanzar** una ejecución fallida sin reproducir antes el fallo, ni pedir a Dependabot
  un rebase sin necesidad.
- **Nada nuevo que gaste minutos** (workflows, jobs, disparadores, navegadores, matrices,
  ejecuciones programadas) sin preguntar antes, indicando cuántos minutos añade.
- Decidido el 27/11/2026 en SF_AccessHub: la integración continua prueba la interfaz solo con
  Chromium (la tableta con WebKit y Edge, en local). Se mantienen la ejecución tras el merge a
  `main`, la integración continua en las PR solo de documentación y Dependabot semanal: no se
  vuelven a proponer salvo que cambie el consumo.

## Azure DevOps

GitHub es provisional: el trabajo pasará a Azure DevOps, incluida la integración continua. Hasta
entonces, no se amplía la integración continua de GitHub Actions con pasos opcionales. Al migrar,
se revisa cómo encajar integración continua y despliegue con la documentación oficial de Azure
DevOps.

## Propio de CoCo

| Quién | Qué |
|---|---|
| CoCo | Cambia los ficheros en el workspace. Antes de cada commit, lista los ficheros cambiados, enseña la diferencia y redacta el mensaje del commit |
| Usuario | En el panel Git del workspace: crea o cambia de rama, hace commit, push y pull |
| Usuario | Abre la PR y hace el merge en GitHub |

CoCo no tiene acceso al Git de los workspaces ni lee el token de GitHub.

- Antes de cambiar ficheros, comprueba con el usuario que la rama está creada en cada workspace
  afectado.
- En cada conversación nueva, ante la primera petición que cambie algo versionado en Git, lo
  primero, antes de tocar ningún fichero, es recordar al usuario que compruebe que hay una rama
  creada y abierta para ese cambio en cada workspace afectado, y esperar su confirmación.
- Al proponer un commit y push, CoCo da el mensaje y, para el comentario, una lista breve de los
  cambios: una línea por cambio, que diga qué se ha hecho y dónde.
- El mensaje del commit no lleva `«»`, `?`, `=` ni `;`. El panel Git de Snowsight falló al hacer
  push con ellos («Cannot destructure property 'inlineRepr'…», 22/12/2026) y funcionó al quitarlos.
- Antes de pedir el commit, revisa la diferencia y quita lo que no es del cambio: los ficheros
  `.folder` vacíos que crea Snowsight al crear una carpeta y `package-lock.json` si `package.json`
  no ha cambiado (el npm del contenedor lo reescribe).
- **«Nube lista»** (PR fusionada): recuerda al usuario cambiar a `main` y hacer pull en el
  workspace, y borrar la rama si ya no hace falta.

啪�"0x8DF6038F2C75F1C"