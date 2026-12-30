PARTIDOS <- c("morena", "pan", "pri", "prd", "pvem", "pt", "mc", "independientes", "otros", "coalicion")
TIPOS <- c("presidencia", "senadurias", "diputaciones", "gubernatura", "diputaciones_locales", "ayuntamientos")
votos <- function() eleccionesMX::votos_municipio
pct <- function(a, b) ifelse(!is.na(b) & b > 0, 100 * a / b, NA_real_)

elige <- function(eleccion, anio) {
  if (length(eleccion) != 1 || !eleccion %in% TIPOS) cli::cli_abort("{.arg eleccion} debe ser {.or {.val {TIPOS}}}.")
  hay <- sort(unique(votos()$anio[votos()$eleccion == eleccion])); if (is.null(anio)) anio <- max(hay)
  if (length(anio) != 1 || !anio %in% hay) cli::cli_abort("No hay {eleccion} de {anio}. Hay de {hay}.")
  as.integer(anio)
}
lugares <- function(d, estado, municipio) {
  if (!is.null(estado) && (is.null(municipio) || length(estado) > 1 && length(municipio) != length(estado))) {
    e <- territorioMX::as_cve_ent(estado); if (anyNA(e)) cli::cli_abort("No reconozco el estado {.val {estado[is.na(e)]}}."); d <- d[substr(d$cvegeo, 1, 2) %in% e, ]
  }
  if (!is.null(municipio)) {
    m <- territorioMX::as_cvegeo(municipio, estado = estado)
    if (anyNA(m)) cli::cli_abort(c("No reconozco {.val {municipio[is.na(m)]}}.", i = "Si el nombre se repite, agrega {.arg estado}."))
    d <- d[d$cvegeo %in% m, ]
  }
  d
}

#' Qué elecciones hay
#'
#' @return Una tabla con cada elección, cuántos municipios y estados trae, y qué parte de los votos
#'   quedó en una coalición sin repartir (`pct_coalicion`).
#' @examples
#' elecciones_disponibles()
#' @export
elecciones_disponibles <- function() {
  v <- votos(); k <- paste(v$eleccion, v$anio)
  r <- do.call(rbind, lapply(split(v, k), function(x) data.frame(eleccion = x$eleccion[1], anio = x$anio[1], municipios = nrow(x), estados = length(unique(substr(x$cvegeo, 1, 2))),
    votos = sum(x$total), pct_coalicion = round(100 * sum(x$coalicion, na.rm = TRUE) / sum(x$total), 1))))
  r <- r[order(match(r$eleccion, TIPOS), r$anio), ]; rownames(r) <- NULL; r
}

#' Resultados de una elección
#'
#' @param eleccion `"presidencia"`, `"senadurias"`, `"diputaciones"`, `"gubernatura"`, `"diputaciones_locales"` o `"ayuntamientos"`.
#' @param anio Año. Si lo dejas vacío, la más reciente que trae el paquete.
#' @param estado,municipio Nombres o claves, como los escribirías. Vacíos: todo el país.
#' @param nivel `"municipio"` o `"estado"`. Por estado no hay `ganador` ni `margen`, porque se suman partidos y no candidaturas.
#' @param formato `"porcentaje"` (del total de votos) o `"votos"`.
#' @param mensajes `FALSE` para que no avise nada.
#' @return Una tabla con una fila por lugar y la `participacion` cuando hay lista nominal (desde 2006).
#' @examples
#' obtener_votos("presidencia", 2024, estado = "Edomex")
#' obtener_votos("diputaciones", 2021, nivel = "estado", formato = "votos")
#' @export
obtener_votos <- function(eleccion = "presidencia", anio = NULL, estado = NULL, municipio = NULL, nivel = c("municipio", "estado"),
                          formato = c("porcentaje", "votos"), mensajes = TRUE) {
  nivel <- match.arg(nivel); formato <- match.arg(formato); anio <- elige(eleccion, anio); v <- votos()
  d <- lugares(v[v$eleccion == eleccion & v$anio == anio, ], estado, municipio)
  if (!nrow(d)) cli::cli_abort("En {anio} no hubo {eleccion} en ese lugar, o el INE no la publica.")
  if (nivel == "estado") {
    n <- c(PARTIDOS, "nulos", "total", "lista_nominal"); ent <- substr(d$cvegeo, 1, 2)
    s <- lapply(d[n], function(x) as.vector(tapply(x, ent, function(z) if (all(is.na(z))) NA else sum(z, na.rm = TRUE)))); e <- sort(unique(ent))
    d <- data.frame(eleccion = eleccion, anio = anio, cve_ent = e, nombre_estado = territorioMX::as_nombre_estado(e), s)
  } else {
    m <- territorioMX::municipios; i <- match(d$cvegeo, m$cvegeo)
    d <- data.frame(d[c("eleccion", "anio", "cvegeo")], nombre_estado = territorioMX::as_nombre_estado(substr(d$cvegeo, 1, 2)), nombre_municipio = m$nombre_municipio[i], d[-(1:3)])
  }
  d <- d[!(names(d) %in% PARTIDOS) | vapply(d, function(x) any(!is.na(x) & x != 0), TRUE)]
  d$participacion <- round(pct(d$total, d$lista_nominal), 1)
  co <- if ("coalicion" %in% names(d)) round(100 * sum(d$coalicion, na.rm = TRUE) / sum(d$total), 1) else 0
  if (formato == "porcentaje") for (p in intersect(c(PARTIDOS, "nulos"), names(d))) d[[p]] <- round(pct(d[[p]], d$total), 1)
  if (mensajes && co >= 1) cli::cli_inform(c("!" = "{co}% de los votos fue a coaliciones con un solo emblema: est\u00e1n en {.field coalicion}, no en cada partido."))
  rownames(d) <- NULL; d
}

#' Qué tan competida fue una elección
#'
#' Agrega el número efectivo de partidos de Laakso y Taagepera (1979) y una lectura del margen.
#'
#' @param datos Lo que devuelve [obtener_votos()].
#' @return La misma tabla con `partidos_efectivos` y, por municipio, `competencia`: "muy cerrada" (menos de 5 puntos),
#'   "cerrada" (5 a 10), "holgada" (10 a 25) o "sin competencia" (25 o más). Una coalición sin repartir cuenta como un solo partido.
#' @references Laakso, M. y Taagepera, R. (1979). \doi{10.1177/001041407901200101}
#' @examples
#' d <- calcular_competencia(obtener_votos("presidencia", 2024, estado = "Puebla"))
#' table(d$competencia)
#' @export
calcular_competencia <- function(datos) {
  p <- intersect(PARTIDOS, names(datos)); if (!length(p)) cli::cli_abort("{.arg datos} debe venir de {.fn obtener_votos}.")
  m <- as.matrix(datos[p]); m[is.na(m)] <- 0; s <- rowSums(m); q <- m / ifelse(s > 0, s, NA)
  datos$partidos_efectivos <- round(1 / rowSums(q^2), 2)
  if ("margen" %in% names(datos)) datos$competencia <- cut(datos$margen, c(-Inf, 5, 10, 25, Inf), c("muy cerrada", "cerrada", "holgada", "sin competencia"), right = FALSE)
  datos
}

#' Comparar dos elecciones del mismo tipo
#'
#' @param eleccion Tipo de elección, como en [obtener_votos()].
#' @param de,a Los dos años.
#' @param que Un partido (`"morena"`, `"pan"`, ...), `"participacion"` o `"nulos"`.
#' @inheritParams obtener_votos
#' @return Una tabla con el porcentaje en cada año y el `cambio` en puntos. Sólo lugares con las dos elecciones.
#' @examples
#' comparar_votos("presidencia", 2018, 2024, "participacion", nivel = "estado")
#' @export
comparar_votos <- function(eleccion, de, a, que = "participacion", estado = NULL, municipio = NULL, nivel = c("municipio", "estado")) {
  nivel <- match.arg(nivel); f <- function(y) obtener_votos(eleccion, y, estado, municipio, nivel, mensajes = FALSE)
  x <- f(de); y <- f(a); k <- if (nivel == "estado") "cve_ent" else "cvegeo"
  for (z in list(list(x, de), list(y, a))) {
    if (!que %in% names(z[[1]])) cli::cli_abort("{.val {que}} no tiene votos propios en {z[[2]]}. Hay: {.val {setdiff(intersect(c(PARTIDOS, 'nulos', 'participacion'), names(z[[1]])), 'coalicion')}}.")
    if (que %in% PARTIDOS && "coalicion" %in% names(z[[1]]) && any(z[[1]]$coalicion >= 5, na.rm = TRUE)) cli::cli_warn("En {z[[2]]} hay votos de coalici\u00f3n sin repartir: el cambio de {que} puede ser s\u00f3lo por eso.")
  }
  i <- intersect(x[[k]], y[[k]]); n <- intersect(c(k, "nombre_estado", "nombre_municipio"), names(x)); r <- x[match(i, x[[k]]), n]
  r[[paste0(que, "_", de)]] <- x[[que]][match(i, x[[k]])]; r[[paste0(que, "_", a)]] <- y[[que]][match(i, y[[k]])]
  r$cambio <- round(r[[ncol(r)]] - r[[ncol(r) - 1]], 1); r <- r[order(-r$cambio), ]; rownames(r) <- NULL; r
}

#' La historia electoral de un lugar
#'
#' @inheritParams obtener_votos
#' @return Una fila por año, con todos los partidos.
#' @examples
#' historia_votos("presidencia", municipio = "Ecatepec de Morelos", estado = "Edomex")
#' @export
historia_votos <- function(eleccion = "presidencia", estado = NULL, municipio = NULL, nivel = c("municipio", "estado")) {
  nivel <- match.arg(nivel); elige(eleccion, NULL); v <- lugares(votos()[votos()$eleccion == eleccion, ], estado, municipio)
  if (!nrow(v)) cli::cli_abort("No hay {eleccion} en ese lugar.")
  L <- lapply(sort(unique(v$anio)), function(y) obtener_votos(eleccion, y, estado, municipio, nivel, mensajes = FALSE))
  n <- unique(unlist(lapply(L, names))); n <- c(setdiff(n, c(PARTIDOS, "nulos", "total", "lista_nominal", "ganador", "segundo", "margen", "pct_ganador", "participacion")), PARTIDOS, "nulos", "total", "lista_nominal", "participacion", intersect(c("ganador", "segundo", "margen", "pct_ganador"), n))
  r <- do.call(rbind, lapply(L, function(x) { x[setdiff(n, names(x))] <- NA; x[n] })); r[vapply(r, function(x) !all(is.na(x)), TRUE)]
}
