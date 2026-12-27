test_that("multiplica cada valor por cada cantidad", {
  m <- prices_matrix(10:12, c(8, 12))

  expect_equal(unname(m), rbind(c(80, 120), c(88, 132), c(96, 144)))
  expect_identical(dimnames(m), list(c("10", "11", "12"), c("8", "12")))
})

test_that("da los mismos precios que la versión 0.0.1", {
  valor_hora <- c(a = 10, b = 12.5)
  sesiones <- c(8, 12, 24)

  expect_equal(
    prices_matrix(valor_hora, sesiones),
    as.matrix(valor_hora) %*% t(as.matrix(c("8" = 8, "12" = 12, "24" = 24)))
  )
})

test_that("con un solo valor en un lado sigue siendo una matriz con nombres", {
  expect_identical(dim(prices_matrix(10, c(8, 12))), 1:2)
  expect_identical(dim(prices_matrix(c(10, 12), 8)), 2:1)
  expect_identical(dimnames(prices_matrix(10, c(8, 12))), list("10", c("8", "12")))
})

test_that("con un solo valor en ambos lados devuelve un número", {
  expect_identical(prices_matrix(10, 8), c("10" = 80))
})

test_that("los nombres que faltan se completan con el valor", {
  m <- prices_matrix(c(online = 100000, 12750.5), c(minimo = 8, 12))

  expect_identical(rownames(m), c("online", "12750.5"))
  expect_identical(colnames(m), c("minimo", "12"))
  expect_identical(rownames(prices_matrix(c(100000, 1e6), 1:2)), c("100000", "1000000"))
})

test_that("acepta valores faltantes, vectores vacíos y columnas de una matriz", {
  expect_identical(unname(prices_matrix(c(10, NA), 2:3)[2, ]), c(NA_real_, NA_real_))
  expect_identical(dim(prices_matrix(numeric(), 2:3)), c(0L, 2L))
  expect_identical(dim(prices_matrix(matrix(1:3), 2:3)), 3:2)
})

test_that("explica qué argumento está mal", {
  expect_error(prices_matrix("$15.000", 4), "`valor_hora` debe ser num")
  expect_error(prices_matrix("$15.000", 4), "sin separador de miles")
  expect_error(prices_matrix(15000, factor(4)), "`sesiones` debe ser num")
  expect_error(prices_matrix(NULL, 4), "`valor_hora`")
  expect_error(prices_matrix(15000, TRUE), "no logical")
})
