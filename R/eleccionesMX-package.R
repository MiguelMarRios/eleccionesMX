#' @section Qué trae y qué no:
#' * Resultados por municipio publicados por el INE. No trae datos de personas.
#' * Las elecciones locales de 2024 (gubernaturas, ayuntamientos y congresos) no están.
#' * Si una coalición compitió con un solo emblema, sus votos están en `coalicion` y no se
#'   pueden repartir entre sus partidos. Pasa sobre todo en 2000, 2003 y 2006, y en
#'   algunas elecciones locales. La columna `ganador` sí dice qué coalición ganó.
#' @keywords internal
"_PACKAGE"

#' Votos por municipio, 1991 a 2024
#'
#' Una fila por elección, año y municipio.
#'
#' @format Una tabla con `eleccion`, `anio`, `cvegeo`, los votos de cada partido (`morena`, `pan`,
#'   `pri`, `prd`, `pvem`, `pt`, `mc`), `independientes`, `otros`, `coalicion`, `nulos`,
#'   `total`, `lista_nominal`, `ganador` y `segundo` (candidatura con su coalición), `margen` (puntos entre
#'   el primero y el segundo) y `pct_ganador`. Un partido que no compitió con emblema propio queda vacío.
#'   `total` es el del acta: puede pasar por unos cuantos votos a la suma de los partidos.
#' @source Instituto Nacional Electoral, resultados de las elecciones federales y locales.
"votos_municipio"
