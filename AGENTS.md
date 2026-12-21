# Reglas de CoCo: índice

Fuente única de las reglas de trabajo con CoCo. El `AGENTS.md` de cada workspace remite a este
fichero y añade solo lo propio de ese workspace.

Estas reglas son el **espejo** de las de Claude Code (`~/.claude/CLAUDE.md` y `~/.claude/rules/`,
repositorio `claude-config`): los mismos ficheros, con el mismo contenido común. Cada fichero
termina, si hace falta, con un apartado «Propio de CoCo» con lo que solo vale aquí; en Claude Code,
ese apartado es «Propio de Claude Code».

## Al empezar cada conversación

1. Lee este fichero y todos los de `generales/`.
2. Si la conversación es sobre una app, lee también los ficheros de su grupo (tabla «Grupos de
   apps») y el `AGENTS.md` de la raíz de la app.
3. Si se trabaja en una iteración, lee su fichero en `DocumentacionTransversal/<app>/iteraciones/`
   (el que no empieza por `_fin_`).

Lee solo lo necesario de cada fichero: el apartado o las líneas concretas.

## Correspondencia entre nombres, repositorios y workspaces

Las reglas nombran cada repositorio por su nombre (por ejemplo, `contratos/REQUISITOS_COMUNES_APPS.md`).
Cada repositorio es un workspace de Snowsight conectado a Git (`USER$.PUBLIC."<workspace>"`), que
es la copia de trabajo; no hay copias locales.

| Nombre en las reglas | Repositorio de GitHub | Workspace de Snowsight | Contenido |
|---|---|---|---|
| `RCL_CoCo_rules` | `RCL_CoCo_rules` | `RCL_CoCo_rules` | Estas reglas |
| `contratos` | `contratos` | `RCL_Contratos_APPs` | Acuerdos comunes entre apps (`INDEX.md`, `REQUISITOS_COMUNES_APPS.md`) |
| `DocumentacionTransversal` | `DocumentacionTransversal` | `RCL_DOC_APPs` | Documentación personal: iteraciones, pendientes y riesgos de cada app |
| `SF_WebDashboard` | `SF_WebDashboard` | `SF_WebDashboard` | App de Snowflake App Runtime |
| `SF_AccessHub` | `SF_AccessHub` | `SF_AccessHub` | App de Snowflake App Runtime |

`docs_personales/` (nombre usado en ficheros anteriores) equivale a
`DocumentacionTransversal/<app>/`.

### Leer y escribir ficheros de otro workspace

Solo se ve en `/workspace` el workspace donde está abierta la conversación. Los demás se leen y
escriben con `cortex ws`, a través de una copia en `/tmp`:

```bash
cortex ws ls 'USER$.PUBLIC."<workspace>"'
cortex ws cp 'USER$.PUBLIC."<workspace>":/<ruta>/<fichero>' /tmp/<carpeta>/
cortex ws cp /tmp/<carpeta>/<fichero> 'USER$.PUBLIC."<workspace>":/<ruta>/'
```

El destino de `cp` es siempre una carpeta (termina en `/`). Antes de escribir en otro workspace,
comprueba que el usuario ha creado allí la rama de trabajo (`generales/git.md`).

## Generales

Válidas en cualquier conversación y cualquier proyecto.

| Fichero | Contenido |
|---|---|
| `generales/forma_de_trabajar.md` | Idioma, tono, preguntas, fuentes, pendientes y registro de lo hecho |
| `generales/documentacion.md` | Reglas de redacción de toda la documentación |
| `generales/git.md` | Ramas, commits, PR y reparto entre CoCo y el usuario |
| `generales/snowflake.md` | Objetos, `ACCOUNTADMIN`, entorno único y despliegues, credenciales y scripts SQL |
| `generales/entorno_coco.md` | Límites del entorno de CoCo, rol de la conversación e instalaciones |

## Grupos de apps

Reglas comunes a un tipo de app. Cada app nueva se añade a su grupo; un tipo nuevo de app tiene su
propia carpeta.

| Carpeta | Apps | Contenido |
|---|---|---|
| `apps_app_runtime/` | `SF_WebDashboard`, `SF_AccessHub` | `desarrollo.md` (código, diseño, accesibilidad), `comprobaciones.md` (lint y pruebas), `iteraciones.md` (iteraciones, documentación personal y revisiones) |

Los acuerdos técnicos entre apps (roles, objetos, despliegue, seguridad, informes compartidos) no
van aquí: están en `contratos`.

## Cambios en estas reglas

- Cada regla vive en un solo fichero. Antes de añadir una, comprueba que no existe ya en otro.
- **Espejo:** al cambiar una regla común aquí, se cambia igual en las de Claude Code, y al revés,
  cada repositorio en su rama y con su PR. Si no está claro si una regla es común o propia de un
  entorno, va en los dos; después se corrige con el uso.
- Lo general va en `generales/`; lo de un tipo de app, en su grupo; lo de una sola app, en el
  `AGENTS.md` de esa app.
- Al añadir un fichero o un grupo, actualiza las tablas de este índice.
