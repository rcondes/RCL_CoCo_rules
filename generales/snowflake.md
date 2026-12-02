# Snowflake

## Objetos

- No crees ni modifiques objetos de Snowflake salvo que el usuario lo pida expresamente. Tampoco en
  DEV y tampoco solo para pruebas.
- Las consultas de solo lectura (`SELECT`, `SHOW`, `DESCRIBE`) para comprobar algo sí se pueden
  ejecutar sin preguntar.

## Entornos

- DEV y PRO son iguales: mismos usuarios y misma estructura de roles. Solo cambian los objetos
  propios de cada entorno (prefijos `DEV_` y `PRO_`), el aviso de entorno que la app muestra en DEV
  y que PRO recibe solo versiones consolidadas.
- No propongas configuraciones «solo para pruebas» en DEV. Si detectas una diferencia entre DEV y
  PRO, señálala y propón cómo quitarla.

## Apps

- Toda app cumple `contratos/REQUISITOS_COMUNES_APPS.md`. Lee el apartado afectado antes de diseñar
  o cambiar roles, objetos, conexiones, SQL, despliegue o seguridad web.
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
