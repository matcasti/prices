# Balance acumulado de ingresos y gastos

Ordena un registro de ingresos y gastos por fecha y calcula cuánto
dinero queda después de cada movimiento, para saber si alcanza y, si no,
desde cuándo.

## Uso

``` r
prices_balance(data, fecha, valor, balance_inicial = 0, alcanza = TRUE)
```

## Argumentos

- data:

  `data.frame` (o `data.table`, `tibble`) con una fila por movimiento.
  Puede tener otras columnas, como un concepto, que se conservan.

- fecha:

  Columna con la fecha de cada movimiento, o con un número que sirva
  para ordenarlos.

- valor:

  Columna con el monto de cada movimiento: positivo si es un ingreso y
  negativo si es un gasto.

- balance_inicial:

  Dinero disponible antes del primer movimiento.

- alcanza:

  `TRUE` para agregar una columna que indica si el balance se mantiene
  en cero o más.

## Valor

Un `data.table` nuevo (`data` no se modifica), ordenado por `fecha`, con
estas columnas agregadas:

- `balance`: dinero que queda después del movimiento.

- `alcanza`: `TRUE` si `balance` es cero o más. Solo con
  `alcanza = TRUE`.

- `mes`: número del mes, de 1 a 12. Solo si `fecha` es una fecha.

Si `data` ya tiene columnas con esos nombres, se reemplazan.

## Detalles

`fecha` y `valor` se escriben con o sin comillas, y también pueden ser
una variable que guarda el nombre de la columna.

Los movimientos con la misma fecha conservan el orden en que venían. Las
fechas escritas como texto se aceptan solo como año-mes-día
(`"2026-03-31"`).

Si falta el monto de un movimiento, el balance es desconocido (`NA`)
desde ahí en adelante. Los movimientos sin fecha quedan al final. En
ambos casos hay una advertencia que dice cuántas filas revisar.

## Ver también

[finanzas](https://matcasti.github.io/prices/reference/finanzas.md), el
registro de los ejemplos.

## Ejemplos

``` r
prices_balance(finanzas, fecha_pago, valor)
#> Clave <fecha_pago>
#>     fecha_pago       concepto valor balance alcanza   mes
#>         <IDat>         <char> <int>   <num>  <lgcl> <int>
#>  1: 2022-07-01    Venta stock  1000    1000    TRUE     7
#>  2: 2022-07-03       Arriendo  -500     500    TRUE     7
#>  3: 2022-07-05         Comida  -200     300    TRUE     7
#>  4: 2022-07-10 Gastos comunes   -70     230    TRUE     7
#>  5: 2022-07-15    Venta stock   500     730    TRUE     7
#>  6: 2022-07-28    Venta stock   200     930    TRUE     7
#>  7: 2022-07-28      Marketing  -120     810    TRUE     7
#>  8: 2022-07-28   Trabajadores  -500     310    TRUE     7
#>  9: 2022-08-01    Venta stock   100     410    TRUE     8
#> 10: 2022-08-03       Arriendo  -500     -90   FALSE     8
#> 11: 2022-08-05         Comida  -200    -290   FALSE     8
#> 12: 2022-08-10 Gastos comunes   -90    -380   FALSE     8
#> 13: 2022-08-15    Venta stock   700     320    TRUE     8
#> 14: 2022-08-28    Venta stock   300     620    TRUE     8
#> 15: 2022-08-28      Marketing  -120     500    TRUE     8
#> 16: 2022-08-28   Trabajadores  -500       0    TRUE     8

# Empezando con 1.000 en la cuenta
balance <- prices_balance(finanzas, fecha_pago, valor, balance_inicial = 1000)
balance
#> Clave <fecha_pago>
#>     fecha_pago       concepto valor balance alcanza   mes
#>         <IDat>         <char> <int>   <num>  <lgcl> <int>
#>  1: 2022-07-01    Venta stock  1000    2000    TRUE     7
#>  2: 2022-07-03       Arriendo  -500    1500    TRUE     7
#>  3: 2022-07-05         Comida  -200    1300    TRUE     7
#>  4: 2022-07-10 Gastos comunes   -70    1230    TRUE     7
#>  5: 2022-07-15    Venta stock   500    1730    TRUE     7
#>  6: 2022-07-28    Venta stock   200    1930    TRUE     7
#>  7: 2022-07-28      Marketing  -120    1810    TRUE     7
#>  8: 2022-07-28   Trabajadores  -500    1310    TRUE     7
#>  9: 2022-08-01    Venta stock   100    1410    TRUE     8
#> 10: 2022-08-03       Arriendo  -500     910    TRUE     8
#> 11: 2022-08-05         Comida  -200     710    TRUE     8
#> 12: 2022-08-10 Gastos comunes   -90     620    TRUE     8
#> 13: 2022-08-15    Venta stock   700    1320    TRUE     8
#> 14: 2022-08-28    Venta stock   300    1620    TRUE     8
#> 15: 2022-08-28      Marketing  -120    1500    TRUE     8
#> 16: 2022-08-28   Trabajadores  -500    1000    TRUE     8

# Primer movimiento en que el dinero no alcanza
sin_ahorros <- prices_balance(finanzas, fecha_pago, valor)
head(subset(sin_ahorros, !alcanza), 1)
#> Clave <fecha_pago>
#>    fecha_pago concepto valor balance alcanza   mes
#>        <IDat>   <char> <int>   <num>  <lgcl> <int>
#> 1: 2022-08-03 Arriendo  -500     -90   FALSE     8

# Ingresos y gastos de cada mes
aggregate(valor ~ mes + (valor > 0), data = balance, FUN = sum)
#>   mes valor > 0 valor
#> 1   7     FALSE -1390
#> 2   8     FALSE -1410
#> 3   7      TRUE  1700
#> 4   8      TRUE  1100
```
