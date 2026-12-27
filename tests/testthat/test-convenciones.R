# La guía de estilo, comprobada: cada función exportada tiene ayuda con valor,
# ejemplos y funciones relacionadas, se prueba y está en el sitio.

funciones <- sort(getNamespaceExports("prices"))

raiz <- function() {
  for (p in c(test_path("..", ".."), test_path("..", "..", "00_pkg_src", "prices")))
    if (all(file.exists(file.path(p, c("DESCRIPTION", "R", "man"))))) return(p)
  skip("sin los archivos fuente")
}

test_that("cada función tiene ayuda con valor, ejemplos y funciones relacionadas", {
  paginas <- tools::Rd_db(dir = raiz())

  for (f in funciones) {
    pagina <- paginas[[paste0(f, ".Rd")]]
    expect_false(is.null(pagina), label = paste(f, "sin ayuda"))

    partes <- vapply(pagina, function(x) attr(x, "Rd_tag"), "")
    expect_true(all(c("\\value", "\\examples", "\\seealso") %in% partes), label = f)
  }
})

test_that("cada función se prueba y está en el sitio", {
  pruebas <- unlist(lapply(list.files(test_path(), "^test-prices", full.names = TRUE), readLines))
  sitio <- file.path(raiz(), "_pkgdown.yml")
  skip_if_not(file.exists(sitio))

  for (f in funciones) {
    expect_true(any(grepl(paste0(f, "("), pruebas, fixed = TRUE)), label = f)
    expect_true(any(grepl(paste0("- ", f, "$"), readLines(sitio))), label = f)
  }
})

test_that("el código usa solo ASCII fuera de los comentarios", {
  archivos <- list.files(file.path(raiz(), "R"), "[.]R$", full.names = TRUE)
  codigo <- grep("^\\s*#", unlist(lapply(archivos, readLines)), value = TRUE, invert = TRUE)

  expect_identical(codigo[is.na(iconv(codigo, "UTF-8", "ASCII"))], character())
})
