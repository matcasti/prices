# Todos los errores del paquete salen de aquí, sin la llamada interna.
fallar <- function(...) stop(..., call. = FALSE)

# "`a`, `b` y `c`"
enumerar <- function(x) {
  x <- paste0("`", x, "`")
  n <- length(x)

  if (n < 2) return(x)

  paste(paste(x[-n], collapse = ", "), "y", x[n])
}

exigir_numerico <- function(x, nombre) {
  if (is.numeric(x) && !inherits(x, "integer64")) return(invisible(x))

  fallar(
    "`", nombre, "` debe ser num\u00e9rico, no ", class(x)[1], ".",
    if (is.character(x) || is.factor(x))
      " Escribe los montos sin separador de miles, s\u00edmbolo de peso ni comillas: 15000, no \"$15.000\"."
  )
}

# Valor de una columna de `data`, pedida por su nombre (con o sin comillas),
# con una variable que guarda el nombre o con una expresión de sus columnas.
extraer_columna <- function(expr, data, nombre, env) {
  if (is.name(expr) && !as.character(expr) %in% names(data)) {
    guardado <- get0(as.character(expr), envir = env, mode = "character")
    expr <- if (length(guardado) == 1) guardado else as.character(expr)
  }

  if (!is.character(expr)) {
    x <- eval(expr, data, env)
    if (length(x) != nrow(data))
      fallar("`", nombre, "` debe tener un valor por fila (", nrow(data), "), no ", length(x), ".")
    return(x)
  }

  if (!expr %in% names(data)) {
    parecida <- agrep(expr, names(data), max.distance = 0.3, value = TRUE, ignore.case = TRUE)
    fallar(
      "No existe la columna `", expr, "` (argumento `", nombre, "`). ",
      if (length(parecida)) paste0("\u00bfQuisiste decir `", parecida[1], "`?")
      else paste0("Las columnas son ", enumerar(names(data)), ".")
    )
  }

  data[[expr]]
}

# Fechas escritas como texto: solo se aceptan en orden año-mes-día, porque
# "03/04/2026" es ambiguo y ordenado como texto queda mal.
leer_fecha <- function(x) {
  if (is.factor(x)) x <- as.character(x)
  if (!is.character(x)) return(x)

  x[!nzchar(trimws(x))] <- NA
  fecha <- as.Date(x, format = "%Y-%m-%d")
  mala <- which(is.na(fecha) & !is.na(x))

  if (length(mala))
    fallar(
      "`fecha` tiene texto que no es una fecha a\u00f1o-mes-d\u00eda, como \"", x[mala[1]], "\". ",
      "Convi\u00e9rtela antes; si es d\u00eda/mes/a\u00f1o: as.Date(fecha, format = \"%d/%m/%Y\")."
    )

  fecha
}

es_fecha <- function(x) inherits(x, c("Date", "POSIXt"))

filas <- function(n) paste(n, if (n == 1) "fila" else "filas")
