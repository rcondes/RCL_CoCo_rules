# Git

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
  `.folder` vacíos que crea Snowsight al crear una carpeta, la caché de CoCo (`.snowflake/`) y `package-lock.json` si `package.json`
  no ha cambiado (el npm del contenedor lo reescribe).
- **«Nube lista»** (PR fusionada): recuerda al usuario cambiar a `main` y hacer pull en el
  workspace, y borrar la rama si ya no hace falta.
