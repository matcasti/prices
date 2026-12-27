#' Registro de ingresos y gastos de ejemplo
#'
#' Dos meses de movimientos de un negocio pequeño, para probar
#' [prices_balance()].
#'
#' @format Un `data.table` con 16 filas y 3 columnas:
#'
#' * `fecha_pago`: fecha del movimiento.
#' * `concepto`: descripción del movimiento.
#' * `valor`: monto, positivo si es un ingreso y negativo si es un gasto.
#'
#' @seealso [prices_balance()]
#'
#' @examples
#' finanzas
#'
#' # Total por concepto
#' aggregate(valor ~ concepto, data = finanzas, FUN = sum)
"finanzas"
