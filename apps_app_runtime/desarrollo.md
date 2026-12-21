# Desarrollo de apps de Snowflake App Runtime

## Principios de diseño

- Modularidad, sencillez y buenas prácticas oficiales.
- **Accesibilidad:** objetivo WCAG 2.2 AA, tocando lo mínimo de lo que ya funciona.
- Un cambio funcional importante o un cambio significativo de la interfaz se evalúa con el usuario
  antes de hacerlo.

## Código

- Nombres en el código (ficheros, carpetas, rutas, funciones, variables) en inglés. Comentarios y
  textos de la interfaz en castellano, salvo los nombres que deben quedar en inglés (Snowflake,
  App Runtime). Los parámetros de URL que ya están en castellano se mantienen.
- **Reutiliza antes de escribir.** Busca lógica parecida en el proyecto y reutilízala. Cuando
  aparece un segundo uso, mueve la función común a su módulo propietario en lugar de duplicarla.
  Anota en el fichero de la iteración qué se ha reutilizado.
- **Cambios quirúrgicos.** Lo nuevo no rompe nada de lo que ya funciona en la app ni, si genera
  scripts, causa problemas en Snowflake al ejecutarlos. Al tocar código compartido, conserva su
  comportamiento (parámetros nuevos opcionales con el valor de antes) y compruébalo con la batería
  completa. Reorganizar código existente solo con una justificación clara, explicada en el resumen.
- **Consultas a Snowflake por cada objeto de una petición:** en paralelo (`Promise.all`), como los
  módulos que ya lo hacen; nunca `await` dentro de un bucle sobre los objetos.
- **Errores:** nunca `.catch(() => valor)` sin filtrar. Solo los errores de Snowflake se convierten
  en un aviso; el resto se deja subir para que se muestre.
- **Límites y valores fijos:** siempre su constante, nunca el número escrito.

## No crecer sin beneficio

- Cada cambio debe tener un beneficio concreto.
- Un fichero no se divide solo para acortarlo: solo se separan conceptos que de verdad van aparte.
  Antes, una revisión a fondo que quite funciones sin uso y recorte comentarios sin perder calidad.
- Sin capas extra (opciones de compilador más estrictas, más pruebas, abstracciones) salvo que
  compensen claramente.
- Antes de añadir o quitar una prueba, comprueba que no hay otra parecida y que hace falta.

## Despliegue

- Se despliega siempre con el script del repositorio y el usuario de servicio de la app, nunca con
  el usuario de una persona (`contratos/REQUISITOS_COMUNES_APPS.md`, D1 y D4).

## Propio de CoCo

- CoCo no despliega.
