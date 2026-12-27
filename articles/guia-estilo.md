# Guía de estilo

prices es pequeño a propósito: tres funciones que resuelven tareas
distintas. Antes de agregar otra, comprueba que no se logra con una
línea de R sobre el resultado de las que ya existen.

## Funciones

- Los nombres van en `snake_case` y empiezan con `prices_`. Los
  argumentos y las columnas van en español.
- Una función hace una cosa. Lo que comparten va en `R/utils.R`.
- Los cálculos usan todo el vector, sin ciclos, y las tablas usan
  `data.table`.
- Los resultados son exactos. Redondear o dar formato le toca a quien
  usa el resultado, con [`round()`](https://rdrr.io/r/base/Round.html) y
  [`format()`](https://rdrr.io/r/base/format.html).
- Ninguna función modifica los datos de quien la llama.

## Mensajes

- Los errores salen de `fallar()`. Nombran el argumento entre acentos
  graves, dicen qué llegó y cómo corregirlo:

&nbsp;

    #> Error:
    #> ! No existe la columna `fecha` (argumento `fecha`). ¿Quisiste decir `fecha_pago`?

    #> Error:
    #> ! `valor_hora` debe ser numérico, no character. Escribe los montos sin separador de miles, símbolo de peso ni comillas: 15000, no "$15.000".

- Un dato que falta da una advertencia con la cantidad de filas, no un
  error.

## Compatibilidad

Los scripts escritos para una versión anterior siguen funcionando. Un
argumento que se retira se marca con
[lifecycle](https://lifecycle.r-lib.org) y conserva el resultado de
antes.

## Documentación y código

- Cada función tiene ayuda con `@returns`, `@seealso` y ejemplos que se
  pueden copiar.
- El código usa solo ASCII; las tildes de los mensajes se escriben como
  `\u00e9`. En los comentarios y la ayuda van normales.

## Pruebas

Cada función se prueba con un resultado calculado a mano y con datos
difíciles: valores faltantes, cero filas, un solo valor, texto donde va
un número. `tests/testthat/test-convenciones.R` comprueba las reglas de
esta guía.
