<div class="wr-hero">
<img src="logo.png" class="wr-hero-logo" alt="Logo de prices">
<div>
<p class="wr-hero-title">Fija tus precios y mira si el dinero alcanza</p>
<p class="wr-hero-lead">prices es un paquete de R para quienes cobran por hora
o por sesión. Arma listas de precios y planes con descuento, y ordena tus
ingresos y gastos para saber cuánto queda después de cada uno.</p>
<p class="wr-hero-buttons">
<a class="btn wr-btn-solid btn-lg" href="articles/prices.html">Primeros pasos</a>
<a class="btn wr-btn-ghost btn-lg" href="reference/index.html">Funciones</a>
</p>
</div>
</div>

<div class="wr-badges">

[![R-CMD-check](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/matcasti/prices/actions/workflows/R-CMD-check.yaml)
[![Codecov test coverage](https://codecov.io/gh/matcasti/prices/graph/badge.svg)](https://app.codecov.io/gh/matcasti/prices)

</div>

## Qué hace

<div class="wr-cards">
<a class="wr-card" href="reference/prices_matrix.html">
<span class="wr-card-step">Lista de precios</span>
<span class="wr-card-text">Cuánto cuesta cada combinación de valor por hora y cantidad de sesiones.</span>
</a>
<a class="wr-card" href="reference/prices_ranges.html">
<span class="wr-card-step">Planes con descuento</span>
<span class="wr-card-text">El valor por sesión baja de forma pareja entre el primer plan y el último.</span>
</a>
<a class="wr-card" href="reference/prices_balance.html">
<span class="wr-card-step">Balance</span>
<span class="wr-card-text">Lo que queda después de cada ingreso y gasto, y desde cuándo no alcanza.</span>
</a>
</div>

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
