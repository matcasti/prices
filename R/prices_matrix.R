#' Tabla de precios por hora y cantidad de sesiones
#'
#' Multiplica cada valor por hora por cada cantidad de sesiones, para ver de
#' una vez cuánto cuesta cada combinación.
#'
#' @param valor_hora Vector numérico con uno o más valores por hora (o por
#'   sesión).
#' @param sesiones Vector numérico con una o más cantidades de sesiones (u
#'   horas).
#'
#' @details Las filas y columnas llevan los nombres de cada vector; donde no
#'   hay nombre se usa el valor.
#'
#' @returns Una matriz con una fila por valor de `valor_hora` y una columna
#'   por valor de `sesiones`. Si ambos tienen un solo valor, el producto como
#'   un número.
#'
#' @seealso [prices_ranges()] cuando el valor por sesión cambia con la
#'   cantidad de sesiones.
#'
#' @examples
#' prices_matrix(valor_hora = c(12000, 15000), sesiones = c(4, 8, 12))
#'
#' # Con nombres
#' prices_matrix(
#'   valor_hora = c(online = 15000, presencial = 20000, domicilio = 28000),
#'   sesiones = c(suelta = 1, mensual = 4, trimestral = 12)
#' )
#'
#' @export
prices_matrix <- function(valor_hora, sesiones) {
  exigir_numerico(valor_hora, "valor_hora")
  exigir_numerico(sesiones, "sesiones")

  valor_hora <- completar_nombres(valor_hora)
  sesiones <- completar_nombres(sesiones)

  if (length(valor_hora) == 1 && length(sesiones) == 1)
    return(valor_hora * sesiones)

  outer(valor_hora, sesiones)
}

completar_nombres <- function(x) {
  nombres <- names(x)
  if (is.null(nombres)) nombres <- character(length(x))

  vacios <- is.na(nombres) | nombres == ""
  nombres[vacios] <- format(
    x[vacios], scientific = FALSE, trim = TRUE, digits = 15, drop0trailing = TRUE
  )

  # as.vector(): una columna de una matriz tambien sirve como vector
  stats::setNames(as.vector(x), nombres)
}
