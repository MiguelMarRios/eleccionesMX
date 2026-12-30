# Qué tan competida fue una elección

Agrega el número efectivo de partidos de Laakso y Taagepera (1979) y una
lectura del margen.

## Usage

``` r
calcular_competencia(datos)
```

## Arguments

- datos:

  Lo que devuelve
  [`obtener_votos()`](https://miguelmarrios.github.io/eleccionesMX/reference/obtener_votos.md).

## Value

La misma tabla con `partidos_efectivos` y, por municipio, `competencia`:
"muy cerrada" (menos de 5 puntos), "cerrada" (5 a 10), "holgada" (10 a
25) o "sin competencia" (25 o más). Una coalición sin repartir cuenta
como un solo partido.

## References

Laakso, M. y Taagepera, R. (1979).
[doi:10.1177/001041407901200101](https://doi.org/10.1177/001041407901200101)

## Examples

``` r
d <- calcular_competencia(obtener_votos("presidencia", 2024, estado = "Puebla"))
table(d$competencia)
#> 
#>     muy cerrada         cerrada         holgada sin competencia 
#>               5               4              18             190 
```
