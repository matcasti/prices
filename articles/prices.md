# Primeros pasos

Este artículo es para ti si cobras por hora o por sesión y nunca has
usado R. Al terminar tendrás una lista de precios y un registro que te
dice cuánto dinero queda después de cada movimiento.

## 1. Instala lo necesario

Instala dos programas, en este orden:

- **R**, el lenguaje, desde <https://cran.r-project.org>.
- **RStudio**, la ventana en que se escribe, desde
  <https://posit.co/download/rstudio-desktop/>.

Abre RStudio. Abajo a la izquierda está la *consola*: escribe ahí una
línea y presiona Enter para ejecutarla. Instala prices una sola vez:

``` r

install.packages("remotes")
remotes::install_github("matcasti/prices")
```

Y cárgalo cada vez que abras RStudio:

``` r

library(prices)
```

Para no perder tu trabajo, escribe las líneas en un archivo (*File \>
New File \> R Script*) y ejecútalas con *Ctrl + Enter* (*Cmd + Enter* en
Mac).

## 2. Arma tu lista de precios

[`prices_matrix()`](https://matcasti.github.io/prices/reference/prices_matrix.md)
multiplica cada valor por hora por cada cantidad de sesiones. Los
números van sin separador de miles: `15000`, no `15.000`, que para R es
quince.

``` r

prices_matrix(
  valor_hora = c(online = 15000, presencial = 20000, domicilio = 28000),
  sesiones = c(suelta = 1, mensual = 4, trimestral = 12)
)
#>            suelta mensual trimestral
#> online      15000   60000     180000
#> presencial  20000   80000     240000
#> domicilio   28000  112000     336000
```

[`c()`](https://rdrr.io/r/base/c.html) junta varios valores, y el texto
antes de cada `=` es el nombre que aparece en la tabla.

## 3. Ofrece planes con descuento

[`prices_ranges()`](https://matcasti.github.io/prices/reference/prices_ranges.md)
reparte el valor por sesión entre dos precios. Aquí, el plan de 4
sesiones cuesta 20.000 por sesión y el de 24, 16.000:

``` r

planes <- prices_ranges(valor_hora = c(20000, 16000), sesiones = c(4, 8, 12, 24))
planes
#>   sesiones valor_hora valor_plan
#> 1        4   20000.00    80000.0
#> 2        8   18666.67   149333.3
#> 3       12   17333.33   208000.0
#> 4       24   16000.00   384000.0
```

La flecha `<-` guarda el resultado con un nombre, `planes`, para usarlo
después. Con `$` se toma una de sus columnas. Así se redondea el valor
por sesión a miles y se recalcula el total:

``` r

planes$valor_hora <- round(planes$valor_hora, -3)
planes$valor_plan <- planes$sesiones * planes$valor_hora

format(planes, big.mark = ".", decimal.mark = ",")
#>   sesiones valor_hora valor_plan
#> 1        4     20.000     80.000
#> 2        8     19.000    152.000
#> 3       12     17.000    204.000
#> 4       24     16.000    384.000
```

Revisa que un plan más largo nunca cueste menos que uno más corto. Pasa
cuando el descuento es muy grande para la diferencia de sesiones:

``` r

prices_ranges(valor_hora = c(20000, 12000), sesiones = c(4, 5))
#>   sesiones valor_hora valor_plan
#> 1        4      20000      80000
#> 2        5      12000      60000
```

## 4. Lee tu registro de ingresos y gastos

Lleva tu registro en una planilla con una fila por movimiento y tres
columnas: la fecha, el concepto y el valor, positivo si entra dinero y
negativo si sale. Guárdala como `csv` y léela así:

``` r

registro <- read.csv("registro.csv")
```

Si tu Excel está en español, el archivo suele separar las columnas con
punto y coma. En ese caso usa `read.csv2("registro.csv")`. Si R no
encuentra el archivo,
[`file.choose()`](https://rdrr.io/r/base/file.choose.html) abre una
ventana para buscarlo: `read.csv(file.choose())`.

Para seguir este ejemplo sin un archivo, copia estas líneas:

``` r

registro <- read.csv2(text = "
fecha;concepto;valor
05/03/2026;Arriendo del box;-$200.000
01/03/2026;Plan mensual Ana;$80.000
12/03/2026;Plan mensual Luis;$80.000
20/03/2026;Plan trimestral Eva;$210.000
02/04/2026;Arriendo del box;-$200.000
")
registro
#>        fecha            concepto     valor
#> 1 05/03/2026    Arriendo del box -$200.000
#> 2 01/03/2026    Plan mensual Ana   $80.000
#> 3 12/03/2026   Plan mensual Luis   $80.000
#> 4 20/03/2026 Plan trimestral Eva  $210.000
#> 5 02/04/2026    Arriendo del box -$200.000
```

Dos cosas de esta planilla no le sirven a R, y son las más comunes: los
montos tienen `$` y puntos, y las fechas van como día/mes/año. Se
corrigen con dos líneas:

``` r

registro$valor <- as.numeric(gsub("[$.]", "", registro$valor))
registro$fecha <- as.Date(registro$fecha, format = "%d/%m/%Y")
registro
#>        fecha            concepto   valor
#> 1 2026-03-05    Arriendo del box -200000
#> 2 2026-03-01    Plan mensual Ana   80000
#> 3 2026-03-12   Plan mensual Luis   80000
#> 4 2026-03-20 Plan trimestral Eva  210000
#> 5 2026-04-02    Arriendo del box -200000
```

Si tus montos tienen puntos pero no `$`,
[`read.csv()`](https://rdrr.io/r/utils/read.table.html) los lee como
decimales, y `80.000` queda como 80. Para evitarlo, léelos como texto y
luego corrígelos:
`read.csv("registro.csv", colClasses = c(valor = "character"))`.

## 5. Mira si el dinero alcanza

[`prices_balance()`](https://matcasti.github.io/prices/reference/prices_balance.md)
ordena los movimientos por fecha y calcula lo que queda después de cada
uno. `balance_inicial` es lo que había en la cuenta antes del primero:

``` r

balance <- prices_balance(registro, fecha, valor, balance_inicial = 100000)
balance
#>         fecha            concepto   valor balance alcanza   mes
#>        <Date>              <char>   <num>   <num>  <lgcl> <int>
#> 1: 2026-03-01    Plan mensual Ana   80000  180000    TRUE     3
#> 2: 2026-03-05    Arriendo del box -200000  -20000   FALSE     3
#> 3: 2026-03-12   Plan mensual Luis   80000   60000    TRUE     3
#> 4: 2026-03-20 Plan trimestral Eva  210000  270000    TRUE     3
#> 5: 2026-04-02    Arriendo del box -200000   70000    TRUE     4
```

`alcanza` dice `FALSE` en los días en que el balance está bajo cero. El
5 de marzo, al pagar el arriendo, faltan 20.000: con esa información
puedes cobrar antes o mover el pago.

El mismo balance en un gráfico, con cero como referencia:

``` r

plot(
  balance ~ fecha, data = balance, type = "s", lwd = 2, col = "#2E5C85",
  xlab = "", ylab = "Balance (miles)", yaxt = "n", bty = "l"
)
axis(2, at = axTicks(2), labels = axTicks(2) / 1000, las = 1)
abline(h = 0, lty = 2, col = "#B0413E")
points(balance ~ fecha, data = balance, pch = 19,
       col = ifelse(alcanza, "#2E5C85", "#B0413E"))
```

![Balance después de cada movimiento, en escalones, con una línea en
cero](prices_files/figure-html/balance-1.png)

Y el total de cada mes:

``` r

aggregate(valor ~ mes, data = balance, FUN = sum)
#>   mes   valor
#> 1   3  170000
#> 2   4 -200000
```

Si tu registro tiene más de un año, agrupa también por año:
`aggregate(valor ~ format(fecha, "%Y-%m"), data = balance, FUN = sum)`.

## 6. Guarda el resultado

``` r

write.csv2(balance, "balance.csv", row.names = FALSE)
```

El archivo queda en la carpeta que muestra
[`getwd()`](https://rdrr.io/r/base/getwd.html) y se abre con Excel en
español.

## Mensajes frecuentes

**`valor` debe ser numérico, no character.** La columna es texto porque
tiene `$`, puntos o alguna palabra. Corrígela como en el paso 4. Si
aparece la advertencia *NAs introduced by coercion*, alguna celda no era
un número: búscala con `registro[is.na(registro$valor), ]`.

**No existe la columna.** El nombre no está escrito igual que en la
planilla. `names(registro)` muestra los nombres como los leyó R. Si el
primero trae caracteres raros antes, agrega `fileEncoding = "UTF-8-BOM"`
al leer el archivo.

**Las tildes se ven mal.** Guarda la planilla desde Excel como *CSV
UTF-8* y léela con `fileEncoding = "UTF-8-BOM"`.

**Falta `valor` en 2 filas.** Hay movimientos sin monto, y desde el
primero de ellos no se puede saber el balance. Complétalos o quítalos
con `subset(registro, !is.na(valor))`.
