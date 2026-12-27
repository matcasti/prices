# Tabla de precios por hora y cantidad de sesiones

Multiplica cada valor por hora por cada cantidad de sesiones, para ver
de una vez cuánto cuesta cada combinación.

## Uso

``` r
prices_matrix(valor_hora, sesiones)
```

## Argumentos

- valor_hora:

  Vector numérico con uno o más valores por hora (o por sesión).

- sesiones:

  Vector numérico con una o más cantidades de sesiones (u horas).

## Valor

Una matriz con una fila por valor de `valor_hora` y una columna por
valor de `sesiones`. Si ambos tienen un solo valor, el producto como un
número.

## Detalles

Las filas y columnas llevan los nombres de cada vector; donde no hay
nombre se usa el valor.

## Ver también

[`prices_ranges()`](https://matcasti.github.io/prices/reference/prices_ranges.md)
cuando el valor por sesión cambia con la cantidad de sesiones.

## Ejemplos

``` r
prices_matrix(valor_hora = c(12000, 15000), sesiones = c(4, 8, 12))
#>           4      8     12
#> 12000 48000  96000 144000
#> 15000 60000 120000 180000

# Con nombres
prices_matrix(
  valor_hora = c(online = 15000, presencial = 20000, domicilio = 28000),
  sesiones = c(suelta = 1, mensual = 4, trimestral = 12)
)
#>            suelta mensual trimestral
#> online      15000   60000     180000
#> presencial  20000   80000     240000
#> domicilio   28000  112000     336000
```
