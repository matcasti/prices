# Registro de ingresos y gastos de ejemplo

Dos meses de movimientos de un negocio pequeño, para probar
[`prices_balance()`](https://matcasti.github.io/prices/reference/prices_balance.md).

## Uso

``` r
finanzas
```

## Formato

Un `data.table` con 16 filas y 3 columnas:

- `fecha_pago`: fecha del movimiento.

- `concepto`: descripción del movimiento.

- `valor`: monto, positivo si es un ingreso y negativo si es un gasto.

## Ver también

[`prices_balance()`](https://matcasti.github.io/prices/reference/prices_balance.md)

## Ejemplos

``` r
finanzas
#> Clave <fecha_pago>
#>     fecha_pago       concepto valor
#>         <IDat>         <char> <int>
#>  1: 2022-07-01    Venta stock  1000
#>  2: 2022-07-03       Arriendo  -500
#>  3: 2022-07-05         Comida  -200
#>  4: 2022-07-10 Gastos comunes   -70
#>  5: 2022-07-15    Venta stock   500
#>  6: 2022-07-28    Venta stock   200
#>  7: 2022-07-28      Marketing  -120
#>  8: 2022-07-28   Trabajadores  -500
#>  9: 2022-08-01    Venta stock   100
#> 10: 2022-08-03       Arriendo  -500
#> 11: 2022-08-05         Comida  -200
#> 12: 2022-08-10 Gastos comunes   -90
#> 13: 2022-08-15    Venta stock   700
#> 14: 2022-08-28    Venta stock   300
#> 15: 2022-08-28      Marketing  -120
#> 16: 2022-08-28   Trabajadores  -500

# Total por concepto
aggregate(valor ~ concepto, data = finanzas, FUN = sum)
#>         concepto valor
#> 1       Arriendo -1000
#> 2         Comida  -400
#> 3 Gastos comunes  -160
#> 4      Marketing  -240
#> 5   Trabajadores -1000
#> 6    Venta stock  2800
```
