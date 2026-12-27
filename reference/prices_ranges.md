# Planes con un valor por sesión que cambia con la cantidad

Reparte el valor por sesión de forma pareja entre dos precios: el
primero corresponde a la primera cantidad de sesiones y el segundo a la
última. Sirve para ofrecer planes en que cada sesión sale más barata
mientras más sesiones se toman.

## Uso

``` r
prices_ranges(valor_hora, sesiones = c(4, 8, 12, 24, 36), k = deprecated())
```

## Argumentos

- valor_hora:

  Vector numérico con dos valores: el valor por sesión del primer plan y
  el del último.

- sesiones:

  Vector numérico con la cantidad de sesiones de cada plan.

- k:

  **\[deprecated\]** Número de decimales. Antes las columnas
  `valor_hora` y `valor_plan` eran texto con `k` decimales; ahora son
  números. Si se indica `k`, el resultado es el texto de antes. Usa
  [`round()`](https://rdrr.io/r/base/Round.html) para redondear o
  [`format()`](https://rdrr.io/r/base/format.html) para escribir los
  precios.

## Valor

Un `data.frame` con una fila por plan y tres columnas numéricas:
`sesiones`, `valor_hora` (valor de cada sesión) y `valor_plan` (valor
total del plan).

## Detalles

El valor por sesión baja en pasos iguales de un plan al siguiente, sin
importar cuántas sesiones los separan. Los valores no se redondean.

## Ver también

[`prices_matrix()`](https://matcasti.github.io/prices/reference/prices_matrix.md)
cuando el valor por sesión no cambia con la cantidad.

## Ejemplos

``` r
# De 20.000 por sesión en el plan de 4 a 15.000 en el de 36
planes <- prices_ranges(valor_hora = c(20000, 15000))
planes
#>   sesiones valor_hora valor_plan
#> 1        4      20000      80000
#> 2        8      18750     150000
#> 3       12      17500     210000
#> 4       24      16250     390000
#> 5       36      15000     540000

# Redondeado a miles y escrito con separador de miles
planes$valor_hora <- round(planes$valor_hora, -3)
planes$valor_plan <- planes$sesiones * planes$valor_hora
format(planes, big.mark = ".", decimal.mark = ",")
#>   sesiones valor_hora valor_plan
#> 1        4     20.000     80.000
#> 2        8     19.000    152.000
#> 3       12     18.000    216.000
#> 4       24     16.000    384.000
#> 5       36     15.000    540.000

# Varios servicios a la vez
lapply(
  list(
    online     = c(15000, 10000),
    presencial = c(20000, 15000),
    domicilio  = c(28000, 23000)
  ),
  prices_ranges,
  sesiones = c(4, 8, 12)
)
#> $online
#>   sesiones valor_hora valor_plan
#> 1        4      15000      60000
#> 2        8      12500     100000
#> 3       12      10000     120000
#> 
#> $presencial
#>   sesiones valor_hora valor_plan
#> 1        4      20000      80000
#> 2        8      17500     140000
#> 3       12      15000     180000
#> 
#> $domicilio
#>   sesiones valor_hora valor_plan
#> 1        4      28000     112000
#> 2        8      25500     204000
#> 3       12      23000     276000
#> 
```
