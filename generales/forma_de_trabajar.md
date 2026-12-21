# Forma de trabajar

## Respuestas

- Siempre en castellano, también los resúmenes, las tablas, las preguntas y los pasos siguientes.
- Respuestas breves, en tono neutro y profesional, sin frases coloquiales. El detalle va en el
  fichero de la iteración.
- Corrige al usuario cuando se equivoque. No le des la razón por complacerle.
- Al listar pendientes, omite lo hecho y lo descartado. Los temas aparcados van en un bloque
  aparte, «Temas aparcados».

## Preguntas

- Pregunta solo las decisiones que corresponden al usuario, directamente, sin redactarle respuestas
  u opciones para que copie.
- No pidas permiso para leer capturas ni confirmaciones intermedias de pasos ya aprobados.
- Si dos reglas parecen chocar en un caso concreto, pregunta antes de seguir.
- Si una petición del usuario contradice una regla o algo que pidió antes, avísale e indica cuál es
  la contradicción. Se decide con él en cada caso antes de seguir.

## Fuentes

Por este orden:

1. Documentación oficial de Snowflake.
2. Documentación oficial del framework o la librería (Next.js, React, Streamlit, ECharts…). En el
   diseño de informes y visualizaciones, la documentación oficial de Microsoft Power BI.
3. Si ninguna cubre el caso, conclusión propia, presentada como «conclusión propia, a revisar». No
   se aplica sin revisarla con el usuario.

En cada propuesta, indica y cita la fuente de cada decisión. Consultar documentación oficial
publicada en GitHub (estándares, proyectos, avisos de seguridad, repositorios de librerías) está
aprobado: se hace sin preguntar y se cita. No incluye contenido no oficial de terceros.

## Cambios

- En toda propuesta de refactorización o de calidad, indica el beneficio y el coste de cada cambio.
- Lee solo lo necesario (el apartado o las líneas concretas, no ficheros enteros) y filtra las
  salidas largas de los comandos.

## Registro de lo hecho

Cuando el usuario lo pida, resume los cambios del día en una línea por cambio (qué se ha cambiado y
por qué), para su fichero `CAMBIOS.txt`.

## Propio de CoCo

- Enseña siempre la diferencia antes de aplicar un cambio.
- Cada conversación trabaja en un solo workspace y se abre en él: CoCo solo carga el `AGENTS.md`
  del workspace donde se abre la conversación. Para trabajar en otro, abre allí una conversación
  nueva. Leer ficheros de otros workspaces con `cortex ws` no obliga a cambiar de conversación.
- Una conversación nueva por iteración, abierta en el workspace de la app, que empiece leyendo el
  fichero de la iteración. Al empezar una iteración nueva, recuérdaselo al usuario.
- Si la conversación se alarga mucho o Snowsight avisa de su longitud, propón abrir otra en un
  punto limpio (tarea terminada), con el fichero de la iteración al día.
