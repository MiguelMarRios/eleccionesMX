# Mapa de una elección

Mapa de una elección

## Usage

``` r
mapa_votos(datos, que = "participacion", titulo = NULL)
```

## Arguments

- datos:

  Lo que devuelve
  [`obtener_votos()`](https://miguelmarrios.github.io/eleccionesMX/reference/obtener_votos.md)
  por municipio, o
  [`comparar_votos()`](https://miguelmarrios.github.io/eleccionesMX/reference/comparar_votos.md).

- que:

  Columna que se dibuja: `"participacion"`, `"margen"`, `"cambio"` o un
  partido. Todos los partidos usan la misma escala de color.

- titulo:

  Título del mapa.

## Value

Una gráfica de ggplot2.

## Examples

``` r
if (requireNamespace("contextoMX", quietly = TRUE) && requireNamespace("sf", quietly = TRUE) &&
    requireNamespace("ggplot2", quietly = TRUE)) {
  mapa_votos(obtener_votos("presidencia", 2024, estado = "Morelos"), "participacion")
}
```
