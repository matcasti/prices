![Logo de prices](logo.png)

Fija tus precios y mira si el dinero alcanza

prices es un paquete de R para quienes cobran por hora o por sesión.
Arma listas de precios y planes con descuento, y ordena tus ingresos y
gastos para saber cuánto queda después de cada uno.

[Primeros pasos](https://matcasti.github.io/prices/articles/prices.md)
[Funciones](https://matcasti.github.io/prices/reference/index.md)

[![R-CMD-check](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/matcasti/prices/graph/badge.svg)](https://app.codecov.io/gh/matcasti/prices)

## Qué hace

[Lista de precios Cuánto cuesta cada combinación de valor por hora y
cantidad de
sesiones.](https://matcasti.github.io/prices/reference/prices_matrix.md)
[Planes con descuento El valor por sesión baja de forma pareja entre el
primer plan y el
último.](https://matcasti.github.io/prices/reference/prices_ranges.md)
[Balance Lo que queda después de cada ingreso y gasto, y desde cuándo no
alcanza.](https://matcasti.github.io/prices/reference/prices_balance.md)

## Instalación

``` r

# install.packages("remotes")
remotes::install_github("matcasti/prices")
```

## Un ejemplo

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
