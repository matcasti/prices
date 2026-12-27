# prices 0.1.0

## Cambios que conviene revisar

* `prices_ranges()` ahora devuelve `valor_hora` y `valor_plan` como números
  sin redondear, listos para sumar o multiplicar. Antes eran texto. El
  argumento `k` queda obsoleto: si se indica, el resultado sigue siendo el
  texto de antes, con un aviso.
* `prices_balance()` ahora ordena los movimientos por fecha, como decía su
  ayuda. Antes acumulaba en el orden en que venían las filas, y el balance
  era incorrecto si no estaban ordenadas.

## Mejoras

* `prices_balance()`:
    * acepta el nombre de una columna guardado en una variable;
    * funciona con datos sin filas y con un número en `fecha`;
    * avisa cuántas filas no tienen monto o fecha;
    * rechaza las fechas escritas como día/mes/año, que se ordenaban mal, y
      dice cómo convertirlas;
    * una suma de decimales que da cero ya no aparece como que no alcanza.
* `prices_matrix()` completa los nombres que faltan con el valor y escribe
  `100000` en lugar de `1e+05`.
* Los errores están en español, nombran el argumento y dicen cómo corregirlo.

## Documentación

* Sitio nuevo, con el artículo "Primeros pasos" para quienes nunca han usado
  R y una guía de estilo para quienes quieran contribuir.

# prices 0.0.1

* Primera versión, con `prices_matrix()`, `prices_ranges()`,
  `prices_balance()` y los datos `finanzas`.
