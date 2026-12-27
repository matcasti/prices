# Cómo contribuir a prices

Gracias por querer mejorar prices. La [guía de
estilo](https://matcasti.github.io/prices/articles/guia-estilo.html)
dice cómo está escrito el paquete.

## Avisar de un error

Abre un [issue](https://github.com/matcasti/prices/issues) con el código
más corto que muestra el problema, lo que esperabas y lo que obtuviste.
No incluyas montos ni nombres reales: basta con inventar unas pocas
filas.

## Corregir la documentación

Puedes corregir una falta directamente en GitHub. Las páginas de ayuda
se generan desde los comentarios `#'` de los archivos en `R/`, y
`README.md` desde `README.Rmd`: edita esos archivos, no los generados.

## Cambiar el código

1.  Si es más que un arreglo pequeño, abre antes un issue para
    conversarlo.
2.  Haz una copia con
    `usethis::create_from_github("matcasti/prices", fork = TRUE)` e
    instala lo necesario con `devtools::install_dev_deps()`.
3.  Haz el cambio, agrega una prueba que falle sin él y una línea en
    `NEWS.md`.
4.  Ejecuta `devtools::document()` y `devtools::check()`: no debe haber
    errores, advertencias ni notas.
5.  Envía el pull request con `usethis::pr_push()`.

## Código de conducta

Al participar aceptas el [código de
conducta](https://matcasti.github.io/prices/CODE_OF_CONDUCT.md).
