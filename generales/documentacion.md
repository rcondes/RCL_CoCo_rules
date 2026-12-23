# Documentación

Vale para la documentación de los repositorios (`docs/`, README), los comentarios del código y la
documentación personal, salvo donde se indica.

## Redacción

- Describe solo el estado actual, como si fuera la primera versión: sin historia («antes…», «ya no
  hace falta…»), sin referencias a versiones y sin expresiones ligadas a un momento («hoy hay»,
  «todavía», «por ahora», «nuevo», «ya instalado»). «Hoy» como concepto de la app (la fecha actual
  de quien la usa) sí vale, y también las secuencias dentro de un comportamiento descrito.
- Sin comparaciones implícitas con un estado anterior («unos KB en lugar de varios MB», «fuente
  reducida»): se describe lo que hay. Si algo cambia o se quita, se reescribe el texto como si
  fuera nuevo.
- Tono neutro y profesional, sin frases coloquiales.
- Lo que esté por decidir se marca literalmente como «PENDIENTE DECIDIR».
- Etiquetas sin nombres técnicos: «Tipo de factura», no «Tipo de factura (COD_INVOICE_TYPE)».

## Contenido

- Cada app se presenta como nueva: no se compara con otras herramientas ni se presenta como
  sustituta.
- Solo se menciona lo que la app usa: sin alternativas ni tecnologías que no usa.
- Sin especular sobre lo que no existirá al desplegar: se da por hecha la arquitectura definida.
- Nunca nombres reales de bases de datos, esquemas, tablas u otros objetos en la documentación de
  los repositorios ni en los comentarios: siempre genéricos. Los nombres reales solo van en la
  documentación personal (`DocumentacionTransversal`).
- Ningún documento (de los repositorios, personal, contratos o reglas), comentario, mensaje de
  commit ni PR incluye la identificación del usuario (nombre, correo, usuario de GitHub o de
  Snowflake) ni la del asistente como autor (CoCo, Claude o su modelo). Se escribe «el usuario» o
  «el desarrollador».

## Un solo propietario por concepto

- Cada concepto se explica entero en un solo documento; los demás lo mencionan lo mínimo y enlazan
  a él. Si no está claro cuál es el propietario, se decide con el usuario.
- El README es mínimo: qué es, cómo arrancar e índice de documentos con su propietario.
- `contratos` contiene solo lo común a más de una app o a la cuenta. Lo exclusivo de una app va en
  su documentación.

## Separación entre repositorio y documentación personal

- Nada versionado de una app (código, `docs/`, README, pruebas, scripts) hace referencia a
  `DocumentacionTransversal` ni a `docs_personales/`. Excepciones: nombrar `docs_personales/` como
  carpeta excluida en la configuración de una herramienta (`cspell.json`, `app.yml`) y el
  `AGENTS.md` de la raíz de cada repositorio.
- La documentación personal sí puede enlazar la del repositorio.

## Documento de instalación

- Agrupado por quién hace cada cosa: contexto común, tabla de secuencia (paso, qué, quién, con
  enlaces) y un apartado por persona.
- Pasos con numeración global en orden de ejecución y un solo responsable cada uno (los
  compartidos se dividen).
- En cada paso: «Requiere», «Dónde» (herramienta y rol) y «Al terminar» (a quién avisar).

## Capturas

- Siempre con el tema oscuro. Solo se regeneran cuando cambia lo que muestran.
