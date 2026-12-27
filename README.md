
<!-- README.md se genera a partir de README.Rmd. Edita ese archivo. -->

# prices <a href="https://matcasti.github.io/prices/"><img src="man/figures/logo.png" align="right" height="138" alt="Sitio de prices" /></a>

<!-- badges: start -->

[![R-CMD-check](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/matcasti/prices/graph/badge.svg)](https://app.codecov.io/gh/matcasti/prices)
<!-- badges: end -->

prices ayuda a quienes cobran por hora o por sesión (kinesiólogos,
profesores, entrenadores, diseñadores) a fijar sus precios y a seguir su
dinero:

- `prices_matrix()`: cuánto cuesta cada combinación de valor por hora y
  cantidad de sesiones.
- `prices_ranges()`: planes en que cada sesión sale más barata mientras
  más sesiones se toman.
- `prices_balance()`: cuánto dinero queda después de cada ingreso y
  gasto, y en qué momento deja de alcanzar.

## Instalación

``` r
# install.packages("remotes")
remotes::install_github("matcasti/prices")
```

## Ejemplo

Una tabla de precios con tres modalidades:

``` r
library(prices)

prices_matrix(
  valor_hora = c(online = 15000, presencial = 20000, domicilio = 28000),
  sesiones = c(suelta = 1, mensual = 4, trimestral = 12)
)
#>            suelta mensual trimestral
#> online      15000   60000     180000
#> presencial  20000   80000     240000
#> domicilio   28000  112000     336000
```

Planes de 4 a 36 sesiones, desde 20.000 hasta 15.000 por sesión:

``` r
prices_ranges(valor_hora = c(20000, 15000))
#>   sesiones valor_hora valor_plan
#> 1        4      20000      80000
#> 2        8      18750     150000
#> 3       12      17500     210000
#> 4       24      16250     390000
#> 5       36      15000     540000
```

El balance de un registro de ingresos y gastos, y el primer día en que
el dinero no alcanza:

``` r
balance <- prices_balance(finanzas, fecha_pago, valor)
tail(balance, 4)
#>    fecha_pago     concepto valor balance alcanza mes
#> 1: 2022-08-15  Venta stock   700     320    TRUE   8
#> 2: 2022-08-28  Venta stock   300     620    TRUE   8
#> 3: 2022-08-28    Marketing  -120     500    TRUE   8
#> 4: 2022-08-28 Trabajadores  -500       0    TRUE   8

head(subset(balance, !alcanza), 1)
#>    fecha_pago concepto valor balance alcanza mes
#> 1: 2022-08-03 Arriendo  -500     -90   FALSE   8
```

Si nunca has usado R, el artículo [Primeros
pasos](https://matcasti.github.io/prices/articles/prices.html) va desde
la instalación hasta leer tu propia planilla.

## Contribuir

Los errores y las ideas se reciben en
[GitHub](https://github.com/matcasti/prices/issues). Antes de proponer
un cambio, lee la [guía para
contribuir](https://github.com/matcasti/prices/blob/master/.github/CONTRIBUTING.md).
Al participar aceptas el [código de
conducta](https://github.com/matcasti/prices/blob/master/.github/CODE_OF_CONDUCT.md).
