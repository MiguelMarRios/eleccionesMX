#' Mapa de una elección
#'
#' @param datos Lo que devuelve [obtener_votos()] por municipio, o [comparar_votos()].
#' @param que Columna que se dibuja: `"participacion"`, `"margen"`, `"cambio"` o un partido. Todos los partidos usan la misma escala de color.
#' @param titulo Título del mapa.
#' @return Una gráfica de ggplot2.
#' @examples
#' if (requireNamespace("contextoMX", quietly = TRUE) && requireNamespace("sf", quietly = TRUE) &&
#'     requireNamespace("ggplot2", quietly = TRUE)) {
#'   mapa_votos(obtener_votos("presidencia", 2024, estado = "Morelos"), "participacion")
#' }
#' @export
mapa_votos <- function(datos, que = "participacion", titulo = NULL) {
  for (p in c("contextoMX", "sf", "ggplot2")) if (!requireNamespace(p, quietly = TRUE)) cli::cli_abort("Para el mapa instala {.pkg {p}}.")
  if (!"cvegeo" %in% names(datos)) cli::cli_abort("El mapa es por municipio: usa {.code nivel = \"municipio\"}.")
  if (!is.numeric(datos[[que]])) cli::cli_abort("{.val {que}} no es una columna con n\u00fameros.")
  g <- contextoMX::municipios_geo; g <- g[substr(g$cvegeo, 1, 2) %in% substr(datos$cvegeo, 1, 2), ]; g$valor <- datos[[que]][match(g$cvegeo, datos$cvegeo)]
  if (!all(substr(g$cvegeo, 1, 5) %in% datos$cvegeo) && nrow(datos) < 40) g <- g[g$cvegeo %in% datos$cvegeo, ]
  e <- if (que == "cambio") { m <- max(abs(g$valor), na.rm = TRUE); ggplot2::scale_fill_gradient2(low = "#7A3E9D", mid = "#F2F2F2", high = "#1B7F5C", limits = c(-m, m), na.value = "#D9D9D9", name = "Cambio, puntos") }
       else ggplot2::scale_fill_gradientn(colours = c("#EEF0F7", "#9FA9D1", "#4C5AA0", "#1D2550"), na.value = "#D9D9D9", name = switch(que, participacion = "Participaci\u00f3n, %", margen = "Margen, puntos", paste0(toupper(que), ", %")))
  ggplot2::ggplot(g) + ggplot2::geom_sf(ggplot2::aes(fill = .data$valor), colour = "white", linewidth = .1) + e +
    ggplot2::labs(title = titulo, caption = "Fuente: INE. L\u00edmites: INEGI.") + ggplot2::theme_void() + ggplot2::theme(plot.title = ggplot2::element_text(face = "bold"), plot.margin = ggplot2::margin(8, 8, 8, 8))
}
utils::globalVariables(".data")
