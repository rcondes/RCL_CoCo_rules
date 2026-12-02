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

- Enseña siempre la diferencia antes de aplicar un cambio.
- En toda propuesta de refactorización o de calidad, indica el beneficio y el coste de cada cambio.
- Lee solo lo necesario (el apartado o las líneas concretas, no ficheros enteros) y filtra las
  salidas largas de los comandos.

## Conversaciones

- Una conversación nueva por iteración, que empiece leyendo su fichero. Al empezar una iteración
  nueva, recuérdaselo al usuario.
- Si la conversación se alarga mucho, propón abrir otra en un punto limpio (tarea terminada), con
  el fichero de la iteración al día.

## Ficheros que se ignoran

- El fichero `.rcl` de la raíz de `__Usuarios`: no se menciona, ni se propone moverlo, ni se lista
  como pendiente en revisiones de claves, pendientes o resúmenes, salvo que el usuario diga lo
  contrario.
