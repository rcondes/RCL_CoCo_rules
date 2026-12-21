# Iteraciones y documentación personal

La documentación personal de cada app está en `DocumentacionTransversal/<app>/`. No forma parte del
repositorio de la app.

## Qué contiene

Solo pendientes, riesgos aceptados, el estado de las iteraciones y los nombres reales. Cómo funciona
la app se explica solo en `docs/` y el README del repositorio: tras cada decisión o cambio de
diseño, actualiza el documento propietario, nunca una copia personal. Antes de crear un documento
personal nuevo, comprueba que su contenido no va en `docs/`.

| Fichero | Contenido |
|---|---|
| `iteraciones/ITERACION_<TEMA>.md` | Una por iteración: objetivo, puntos con su estado, criterios, decisiones y lo reutilizado. Es el traspaso entre sesiones: mantenlo al día. Si tiene un tema, el nombre lo indica (`iteracion_0c_mejoras_seguridad.md`), no solo el número |
| `PENDIENTES.md` | Todo lo pendiente fuera de la iteración en curso: bloqueos para producción, comprobaciones con la app desplegada, decisiones, desarrollo y «Temas aparcados». Solo lo pendiente: lo que se hace, se quita |
| `RIESGOS.md` | Riesgos aceptados, cada uno con por qué se acepta y cuándo revisarlo |

- Los ficheros que empiezan por `_fin_` son iteraciones cerradas y no se leen.
- Los temas aparcados no se abordan hasta que el usuario lo pida, y nunca pasan a la documentación
  del repositorio.
- Marcas: **SF**, documentación oficial de Snowflake; **Propia**, conclusión propia, para revisar
  con el usuario.

## Revisión al terminar un módulo

Antes de la PR de cada módulo y al cerrar cada iteración, responde estas preguntas, corrige lo que
salga, anótalo en el fichero de la iteración y resúmeselo al usuario:

1. **Documentación oficial:** ¿todo lo usado (plataforma, framework, librerías) se ajusta a ella?
   Se cita.
2. **Accesibilidad:** ¿cumple WCAG 2.2 AA? Las pruebas automáticas y, a mano, lo que no cubren
   (teclado, foco, anuncios a lectores de pantalla).
3. **Redundancia:** ¿hay algo duplicado o que se pueda simplificar? Con los criterios de
   `desarrollo.md`.
4. **Facilidad de uso:** ¿la interfaz es amigable y sencilla? Revisando las capturas.
5. **Seguridad:** ¿hay brechas (validación en el servidor, permisos, datos sensibles en pantallas,
   registros o descargas)?
6. **Requisitos comunes:** ¿cumple los apartados afectados de
   `contratos/REQUISITOS_COMUNES_APPS.md`?
7. **Documentación de la app:** ¿están al día las guías, el README y la instalación?
8. **Rendimiento** (solo si el módulo procesa volumen: ficheros, lotes, listas largas): ¿responde
   bien con el máximo que admite? Se mide en la app desplegada.
9. **Identidad visual** (solo si el módulo cambia la interfaz o los ficheros exportados): ¿cumple
   `DocumentacionTransversal/general/IDENTIDAD_VISUAL_APPS.md`? Lo que no cumpla va a
   `PENDIENTES.md`; la guía no se modifica desde las apps.
10. **Hallazgos comunes:** ¿hay entradas de `HALLAZGOS_COMUNES.md` pendientes en esta app? ¿Se ha
    corregido algún error relevante que pueda afectar a otras apps? Si es así, se añade la entrada.

## Hallazgos comunes entre apps

Un error o riesgo que una app descubre y que puede afectar también a otras se anota en
`DocumentacionTransversal/general/hallazgos_comunes/HALLAZGOS_COMUNES.md`, con su causa, su
corrección y qué comprobar, como encargo para las demás. Cada app lo examina, lo anota en su
iteración y quita su nombre de «Pendiente en»; la última, o la primera que la vea caducada (120
días), borra la entrada o la deja en una línea en «Lecciones». Las apps y su estado (las
decomisadas no participan) están en `general/APPS.md`. Se mira al empezar cada iteración y en la
revisión al terminar un módulo (pregunta 10). El procedimiento está en el propio documento. Es de
uso interno: la documentación de las apps no lo menciona; sí la personal.

## Revisión de las pruebas al cerrar cada iteración

Revisa todas las pruebas (unitarias, de integración y de interfaz) y busca las que sobran, se
solapan o se pueden fusionar sin perder cobertura. Comparte primero los hallazgos, con el cambio
propuesto para cada una (fusionar, quitar o mover) y su beneficio y coste. No cambies nada hasta que
el usuario lo apruebe.

## Cierre de una iteración

1. Las dos revisiones anteriores, antes de que el usuario fusione la última PR de la iteración, para
   que lo que salga vaya en esa misma PR. El resumen en PDF, el paso a `PENDIENTES.md` y
   `RIESGOS.md` y el renombrado pueden ir después.
2. Lo que quede pendiente pasa a `PENDIENTES.md`, y los riesgos que se acepten, a `RIESGOS.md`.
3. El fichero se renombra con el prefijo `_fin_` (`_fin_ITERACION_<TEMA>.md`).
4. Se borran los scripts de prueba de la documentación personal cuyos resultados ya estén anotados
   en el fichero `_fin_`.

## Propio de CoCo

- `DocumentacionTransversal` es el workspace `RCL_DOC_APPs`; se lee y se escribe con `cortex ws`
  (`AGENTS.md`).
