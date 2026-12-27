#' Planes con un valor por sesión que cambia con la cantidad
#'
#' Reparte el valor por sesión de forma pareja entre dos precios: el primero
#' corresponde a la primera cantidad de sesiones y el segundo a la última.
#' Sirve para ofrecer planes en que cada sesión sale más barata mientras más
#' sesiones se toman.
#'
#' @param valor_hora Vector numérico con dos valores: el valor por sesión del
#'   primer plan y el del último.
#' @param sesiones Vector numérico con la cantidad de sesiones de cada plan.
#' @param k `r lifecycle::badge("deprecated")` Número de decimales. Antes las
#'   columnas `valor_hora` y `valor_plan` eran texto con `k` decimales; ahora
#'   son números. Si se indica `k`, el resultado es el texto de antes. Usa
#'   [round()] para redondear o [format()] para escribir los precios.
#'
#' @details El valor por sesión baja en pasos iguales de un plan al
#'   siguiente, sin importar cuántas sesiones los separan. Los valores no se
#'   redondean.
#'
#' @returns Un `data.frame` con una fila por plan y tres columnas numéricas:
#'   `sesiones`, `valor_hora` (valor de cada sesión) y `valor_plan` (valor
#'   total del plan).
#'
#' @seealso [prices_matrix()] cuando el valor por sesión no cambia con la
#'   cantidad.
#'
#' @examples
#' # De 20.000 por sesión en el plan de 4 a 15.000 en el de 36
#' planes <- prices_ranges(valor_hora = c(20000, 15000))
#' planes
#'
#' # Redondeado a miles y escrito con separador de miles
#' planes$valor_hora <- round(planes$valor_hora, -3)
#' planes$valor_plan <- planes$sesiones * planes$valor_hora
#' format(planes, big.mark = ".", decimal.mark = ",")
#'
#' # Varios servicios a la vez
#' lapply(
#'   list(
#'     online     = c(15000, 10000),
#'     presencial = c(20000, 15000),
#'     domicilio  = c(28000, 23000)
#'   ),
#'   prices_ranges,
#'   sesiones = c(4, 8, 12)
#' )
#'
#' @export
prices_ranges <- function(valor_hora,
                          sesiones = c(4, 8, 12, 24, 36),
                          k = deprecated()) {
  exigir_numerico(valor_hora, "valor_hora")
  exigir_numerico(sesiones, "sesiones")

  if (length(valor_hora) != 2)
    fallar(
      "`valor_hora` debe tener dos valores, el del primer plan y el del \u00faltimo, no ",
      length(valor_hora), "."
    )
  if (!all(is.finite(valor_hora)))
    fallar("`valor_hora` no puede tener valores faltantes ni infinitos.")

  valores <- seq.int(valor_hora[[1]], valor_hora[[2]], length.out = length(sesiones))

  out <- data.frame(
    sesiones = sesiones,
    valor_hora = valores,
    valor_plan = sesiones * valores
  )

  if (lifecycle::is_present(k)) {
    lifecycle::deprecate_warn(
      "0.1.0", "prices_ranges(k)",
      details = "Los precios ahora son n\u00fameros: usa `round()` o `format()` en el resultado."
    )
    precios <- c("valor_hora", "valor_plan")
    out[precios] <- lapply(out[precios], format, nsmall = k, digits = k)
  }

  out
}
