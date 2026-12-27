#' Balance acumulado de ingresos y gastos
#'
#' Ordena un registro de ingresos y gastos por fecha y calcula cuánto dinero
#' queda después de cada movimiento, para saber si alcanza y, si no, desde
#' cuándo.
#'
#' @param data `data.frame` (o `data.table`, `tibble`) con una fila por
#'   movimiento. Puede tener otras columnas, como un concepto, que se
#'   conservan.
#' @param fecha Columna con la fecha de cada movimiento, o con un número que
#'   sirva para ordenarlos.
#' @param valor Columna con el monto de cada movimiento: positivo si es un
#'   ingreso y negativo si es un gasto.
#' @param balance_inicial Dinero disponible antes del primer movimiento.
#' @param alcanza `TRUE` para agregar una columna que indica si el balance se
#'   mantiene en cero o más.
#'
#' @details
#' `fecha` y `valor` se escriben con o sin comillas, y también pueden ser
#' una variable que guarda el nombre de la columna.
#'
#' Los movimientos con la misma fecha conservan el orden en que venían. Las
#' fechas escritas como texto se aceptan solo como año-mes-día
#' (`"2026-03-31"`).
#'
#' Si falta el monto de un movimiento, el balance es desconocido (`NA`) desde
#' ahí en adelante. Los movimientos sin fecha quedan al final. En ambos casos
#' hay una advertencia que dice cuántas filas revisar.
#'
#' @returns Un `data.table` nuevo (`data` no se modifica), ordenado por
#'   `fecha`, con estas columnas agregadas:
#'
#'   * `balance`: dinero que queda después del movimiento.
#'   * `alcanza`: `TRUE` si `balance` es cero o más. Solo con
#'     `alcanza = TRUE`.
#'   * `mes`: número del mes, de 1 a 12. Solo si `fecha` es una fecha.
#'
#'   Si `data` ya tiene columnas con esos nombres, se reemplazan.
#'
#' @seealso [finanzas], el registro de los ejemplos.
#'
#' @examples
#' prices_balance(finanzas, fecha_pago, valor)
#'
#' # Empezando con 1.000 en la cuenta
#' balance <- prices_balance(finanzas, fecha_pago, valor, balance_inicial = 1000)
#' balance
#'
#' # Primer movimiento en que el dinero no alcanza
#' sin_ahorros <- prices_balance(finanzas, fecha_pago, valor)
#' head(subset(sin_ahorros, !alcanza), 1)
#'
#' # Ingresos y gastos de cada mes
#' aggregate(valor ~ mes + (valor > 0), data = balance, FUN = sum)
#'
#' @export
prices_balance <- function(data,
                           fecha,
                           valor,
                           balance_inicial = 0,
                           alcanza = TRUE) {
  if (missing(data) || missing(fecha) || missing(valor))
    fallar("Faltan argumentos. Escribe, por ejemplo: prices_balance(finanzas, fecha_pago, valor).")
  if (!is.list(data) && !is.matrix(data))
    fallar("`data` debe ser un data.frame, no ", class(data)[1], ".")
  exigir_numerico(balance_inicial, "balance_inicial")
  if (length(balance_inicial) != 1 || !is.finite(balance_inicial))
    fallar("`balance_inicial` debe ser un solo n\u00famero.")
  if (!isTRUE(alcanza) && !isFALSE(alcanza))
    fallar("`alcanza` debe ser TRUE o FALSE.")

  out <- as.data.table(data)
  env <- parent.frame()

  momento <- leer_fecha(extraer_columna(substitute(fecha), out, "fecha", env))
  monto <- extraer_columna(substitute(valor), out, "valor", env)

  if (!es_fecha(momento) && !is.numeric(momento))
    fallar("`fecha` debe tener fechas o n\u00fameros, no ", class(momento)[1], ".")
  if (all(is.na(monto))) monto <- as.numeric(monto)
  exigir_numerico(monto, "valor")

  avisar_faltantes(momento, monto)

  orden <- order(momento)
  acumulado <- balance_inicial + cumsum(as.numeric(monto[orden]))

  # Subconjunto nuevo, así que set() no toca `data`. Con set(), una columna de
  # `data` llamada como una variable de aquí no la reemplaza.
  out <- out[orden]
  set(out, j = "balance", value = acumulado)

  # El redondeo evita que 0.3 - 0.1 - 0.2 (-2.8e-17 en el computador) no alcance
  if (alcanza) set(out, j = "alcanza", value = round(acumulado, 6) >= 0)
  if (es_fecha(momento)) set(out, j = "mes", value = as.POSIXlt(momento[orden])$mon + 1L)

  out[]
}

avisar_faltantes <- function(momento, monto) {
  sin_monto <- sum(is.na(monto))
  sin_fecha <- sum(is.na(momento))

  if (sin_monto)
    warning("Falta `valor` en ", filas(sin_monto), ": el balance queda en NA desde ah\u00ed.",
            call. = FALSE)
  if (sin_fecha)
    warning("Falta `fecha` en ", filas(sin_fecha), ": quedan al final.", call. = FALSE)
}
