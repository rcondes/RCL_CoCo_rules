# Snowflake

## Objetos

- No crees ni modifiques objetos de Snowflake salvo que el usuario lo pida expresamente. Tampoco
  solo para pruebas.
- Las consultas de solo lectura (`SELECT`, `SHOW`, `DESCRIBE`) para comprobar algo sí se pueden
  ejecutar sin preguntar.
- **Tareas con `ACCOUNTADMIN`** (el usuario lo tiene desde el 21/12/2026): solo sobre objetos
  ligados al 100 % a la app, nunca sobre los de otros equipos. Antes, el script completo revisado
  con el usuario, con la documentación oficial de cada sentencia, a quién afecta, cómo deshacerlo y
  una comprobación antes y otra después. Ante cualquier duda, pregunta.

## Un solo entorno

- Cada app se despliega una vez en la cuenta y sus objetos no llevan prefijo de entorno (`DEV_`,
  `PRO_`). La transición está en `DocumentacionTransversal/general/iteraciones/iteracion_entorno_unico.md`.
- No propongas configuraciones ni crees objetos solo para pruebas.
- **Despliegues reversibles:** solo desde `main` actualizado y sin cambios locales; el código se
  revierte con Git y, en Snowflake, cada cambio lleva preparado antes el script que lo deshace.

## Apps

- Toda app cumple `contratos/REQUISITOS_COMUNES_APPS.md` (con el resto de acuerdos entre apps en
  `contratos/INDEX.md`). Lee el apartado afectado antes de diseñar o cambiar roles, objetos,
  conexiones, SQL, despliegue o seguridad web.
- Si una app necesita apartarse de un requisito, o hay que añadir o cambiar uno, propón el cambio en
  ese fichero y pide aprobación. No lo apliques en la app hasta entonces.
- Cada app tiene sus propios roles: no mezcles sus decisiones con las de otra app.

## Credenciales

- Nunca leas, muestres ni escribas credenciales, claves, tokens, `secrets.toml` ni ficheros
  `.env.local`.
- Nunca subas ninguno de ellos a un workspace ni a un repositorio.

## Scripts SQL

- Los scripts que se generen no pueden causar problemas al ejecutarse. Ante la duda, advierte en el
  script en lugar de incluir la sentencia.
- Cada script indica con qué rol se ejecuta.
