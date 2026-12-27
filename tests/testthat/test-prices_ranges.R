test_that("reparte el valor por sesión en pasos iguales", {
  planes <- prices_ranges(c(15, 10))

  expect_identical(planes$sesiones, c(4, 8, 12, 24, 36))
  expect_equal(planes$valor_hora, c(15, 13.75, 12.5, 11.25, 10))
  expect_equal(planes$valor_plan, c(60, 110, 150, 270, 360))
  expect_false(anyNA(match(planes$valor_hora[c(1, 5)], c(15, 10))))
})

test_that("los precios son números sin redondear", {
  planes <- prices_ranges(c(10, 11), sesiones = 1:4)

  expect_type(planes$valor_plan, "double")
  expect_equal(sum(planes$valor_plan), 10 + 2 * (10 + 1 / 3) + 3 * (10 + 2 / 3) + 4 * 11)
})

test_that("con `k` devuelve el texto de la versión 0.0.1 y avisa", {
  lifecycle::expect_deprecated(viejo <- prices_ranges(c(15, 10), k = 3))
  expect_identical(viejo$valor_hora, c("15.000", "13.750", "12.500", "11.250", "10.000"))
  expect_identical(viejo$valor_plan, c(" 60.000", "110.000", "150.000", "270.000", "360.000"))

  lifecycle::expect_deprecated(viejo <- prices_ranges(c(25, 17.5), , 1))
  expect_identical(viejo$valor_hora, c("25.0", "23.1", "21.2", "19.4", "17.5"))
})

test_that("funciona con un plan, con ninguno y con cantidades faltantes", {
  expect_identical(prices_ranges(c(15, 10), 4)$valor_plan, 60)
  expect_identical(nrow(prices_ranges(c(15, 10), numeric())), 0L)
  expect_identical(prices_ranges(c(15, 10), c(4, NA))$valor_plan, c(60, NA))
})

test_that("explica qué argumento está mal", {
  expect_error(prices_ranges(15), "dos valores.*no 1")
  expect_error(prices_ranges(c(15, 12, 10)), "dos valores.*no 3")
  expect_error(prices_ranges(c("15", "10")), "`valor_hora` debe ser num")
  expect_error(prices_ranges(c(15, 10), "4"), "`sesiones` debe ser num")
  expect_error(prices_ranges(c(15, NA)), "faltantes")
  expect_error(prices_ranges(c(15, Inf)), "infinitos")
})
