caja <- data.frame(
  dia = as.Date(c("2026-03-10", "2026-03-01", "2026-04-02")),
  concepto = c("arriendo", "sesiones", "sesiones"),
  monto = c(-500, 300, 400)
)

test_that("ordena por fecha y acumula", {
  b <- prices_balance(caja, dia, monto)

  expect_s3_class(b, "data.table")
  expect_named(b, c("dia", "concepto", "monto", "balance", "alcanza", "mes"))
  expect_identical(b$concepto, c("sesiones", "arriendo", "sesiones"))
  expect_equal(b$balance, c(300, -200, 200))
  expect_identical(b$alcanza, c(TRUE, FALSE, TRUE))
  expect_identical(b$mes, c(3L, 3L, 4L))
})

test_that("con datos ya ordenados da lo mismo que la versión 0.0.1", {
  b <- prices_balance(finanzas, fecha_pago, valor, balance_inicial = 1000)

  expect_equal(b$balance, 1000 + cumsum(finanzas$valor))
  expect_identical(b$concepto, finanzas$concepto)
  expect_identical(b$mes, data.table::month(finanzas$fecha_pago))
})

test_that("las columnas se piden de varias formas", {
  b <- prices_balance(caja, dia, monto)
  f <- "dia"
  v <- "monto"

  expect_equal(prices_balance(caja, "dia", "monto"), b)
  expect_equal(prices_balance(caja, f, v), b)
  expect_equal(prices_balance(caja, as.Date(dia), monto * 2)$balance, b$balance * 2)
  expect_equal(lapply(v, function(col) prices_balance(caja, dia, col))[[1]], b)
})

test_that("una columna con el nombre de una variable interna no interfiere", {
  raro <- cbind(caja, acumulado = 0, orden = 9, out = 1, momento = 2)

  expect_equal(prices_balance(raro, dia, monto)$balance, c(300, -200, 200))
})

test_that("no modifica los datos de quien llama", {
  dt <- data.table::as.data.table(caja)
  antes <- data.table::copy(dt)
  prices_balance(dt, dia, monto)

  expect_identical(dt, antes)
})

test_that("se puede repetir sobre su propio resultado", {
  b <- prices_balance(caja, dia, monto)

  expect_equal(prices_balance(b, dia, monto), b)
})

test_that("los movimientos del mismo día conservan su orden", {
  d <- data.frame(dia = as.Date("2026-01-01"), monto = c(5, -3, -4, 2))

  expect_equal(prices_balance(d, dia, monto)$balance, c(5, 2, -2, 0))
})

test_that("`fecha` puede ser un número y entonces no hay mes", {
  b <- prices_balance(data.frame(n = c(2, 1), monto = c(-1, 3)), n, monto)

  expect_equal(b$balance, c(3, 2))
  expect_named(b, c("n", "monto", "balance", "alcanza"))
})

test_that("acepta fechas con hora, y texto o factor en orden año-mes-día", {
  caja$texto <- c("2026-03-10", "2026-3-1", "2026-04-02")
  caja$hora <- as.POSIXct(paste(caja$dia, "23:30"), tz = "America/Punta_Arenas")

  expect_equal(prices_balance(caja, texto, monto)$balance, c(300, -200, 200))
  expect_equal(prices_balance(caja, factor(texto), monto)$mes, c(3L, 3L, 4L))
  expect_equal(prices_balance(caja, hora, monto)$mes, c(3L, 3L, 4L))
})

test_that("rechaza el texto en otro orden y dice cómo convertirlo", {
  caja$texto <- c("10/03/2026", "01/03/2026", "02/04/2026")

  expect_error(prices_balance(caja, texto, monto), "\"10/03/2026\".*%d/%m/%Y")
  expect_equal(
    prices_balance(caja, as.Date(texto, format = "%d/%m/%Y"), monto)$balance,
    c(300, -200, 200)
  )
})

test_that("sin un monto, el balance es desconocido desde ahí, con aviso", {
  caja$monto[1] <- NA

  expect_warning(b <- prices_balance(caja, dia, monto), "`valor` en 1 fila:")
  expect_equal(b$balance, c(300, NA, NA))
  expect_identical(b$alcanza, c(TRUE, NA, NA))
})

test_that("los movimientos sin fecha quedan al final, con aviso", {
  caja$dia[1:2] <- NA

  expect_warning(b <- prices_balance(caja, dia, monto), "`fecha` en 2 filas")
  expect_identical(b$mes, c(4L, NA, NA))
  expect_equal(b$balance, c(400, -100, 200))
})

test_that("los decimales no hacen que un balance de cero no alcance", {
  b <- prices_balance(data.frame(n = 1:3, monto = c(0.3, -0.1, -0.2)), n, monto)

  expect_true(all(b$alcanza))
})

test_that("montos enteros muy grandes no se desbordan", {
  b <- prices_balance(data.frame(n = 1:2, monto = rep(.Machine$integer.max, 2)), n, monto)

  expect_equal(b$balance[2], 2 * .Machine$integer.max)
})

test_that("funciona con cero filas, una fila y montos todos faltantes", {
  vacio <- prices_balance(caja[0, ], dia, monto)

  expect_identical(nrow(vacio), 0L)
  expect_named(vacio, c("dia", "concepto", "monto", "balance", "alcanza", "mes"))
  expect_equal(prices_balance(caja[1, ], dia, monto, 600)$balance, 100)
  expect_warning(b <- prices_balance(data.frame(n = 1, monto = NA), n, monto), "1 fila")
  expect_identical(b$balance, NA_real_)
})

test_that("acepta listas y matrices", {
  expect_equal(prices_balance(as.list(caja), dia, monto)$balance, c(300, -200, 200))
  expect_equal(prices_balance(cbind(n = 1:2, monto = 3:4), n, monto)$balance, c(3, 7))
})

test_that("`alcanza = FALSE` deja fuera la columna", {
  expect_false("alcanza" %in% names(prices_balance(caja, dia, monto, alcanza = FALSE)))
})

test_that("explica qué está mal", {
  expect_error(prices_balance(caja), "Faltan argumentos")
  expect_error(prices_balance(1:3, dia, monto), "`data` debe ser un data.frame, no integer")
  expect_error(prices_balance(caja, dia, montos), "`montos`.*Quisiste decir `monto`")
  expect_error(prices_balance(caja, xyz, monto), "columnas son `dia`, `concepto` y `monto`")
  expect_error(prices_balance(caja["dia"], dia, xyz), "columnas son `dia`[.]")
  expect_error(prices_balance(caja, dia, concepto), "`valor` debe ser num")
  expect_error(prices_balance(caja, dia, 5), "un valor por fila \\(3\\), no 1")
  expect_error(prices_balance(caja, list(1, 2, 3), monto), "fechas o n")
  expect_error(prices_balance(caja, dia, monto, "mil"), "`balance_inicial`")
  expect_error(prices_balance(caja, dia, monto, c(1, 2)), "un solo n")
  expect_error(prices_balance(caja, dia, monto, NA_real_), "un solo n")
  expect_error(prices_balance(caja, dia, monto, alcanza = NA), "TRUE o FALSE")
})
