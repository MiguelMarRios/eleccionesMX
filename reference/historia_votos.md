# La historia electoral de un lugar

La historia electoral de un lugar

## Usage

``` r
historia_votos(
  eleccion = "presidencia",
  estado = NULL,
  municipio = NULL,
  nivel = c("municipio", "estado")
)
```

## Arguments

- eleccion:

  `"presidencia"`, `"senadurias"`, `"diputaciones"`, `"gubernatura"`,
  `"diputaciones_locales"` o `"ayuntamientos"`.

- estado, municipio:

  Nombres o claves, como los escribirías. Vacíos: todo el país.

- nivel:

  `"municipio"` o `"estado"`. Por estado no hay `ganador` ni `margen`,
  porque se suman partidos y no candidaturas.

## Value

Una fila por año, con todos los partidos.

## Examples

``` r
historia_votos("presidencia", municipio = "Ecatepec de Morelos", estado = "Edomex")
#>      eleccion anio cvegeo nombre_estado    nombre_municipio morena  pan  pri
#> 1 presidencia 1994  15033        México Ecatepec de Morelos     NA 26.1 42.2
#> 2 presidencia 2000  15033        México Ecatepec de Morelos     NA   NA 26.6
#> 3 presidencia 2006  15033        México Ecatepec de Morelos     NA 25.7   NA
#> 4 presidencia 2012  15033        México Ecatepec de Morelos     NA 14.1 34.2
#> 5 presidencia 2018  15033        México Ecatepec de Morelos   52.2 11.7 15.9
#> 6 presidencia 2024  15033        México Ecatepec de Morelos   50.4  9.7 11.8
#>    prd pvem  pt   mc independientes otros coalicion nulos  total lista_nominal
#> 1 20.6  2.2 4.1   NA             NA   2.2       0.4   2.2 598482            NA
#> 2   NA   NA  NA   NA             NA   4.5      67.0   1.8 638832            NA
#> 3   NA   NA  NA   NA             NA   5.5      66.6   1.6 697917       1113659
#> 4 29.4  6.6 6.0  5.1             NA   2.6        NA   2.0 747299       1186569
#> 5  2.5  1.2 4.5  0.8            5.1   3.8        NA   2.1 818124       1248615
#> 6  1.4  6.5 7.4 10.7             NA    NA        NA   2.1 808465       1293582
#>   participacion           ganador                   segundo margen pct_ganador
#> 1            NA               PRI                       PAN   16.2        42.2
#> 2            NA        PAN y PVEM                       PRI   18.2        44.9
#> 3          62.7      PRD, PT y MC                       PAN   26.4        52.0
#> 4          63.0        PRI y PVEM              PRD, PT y MC    0.3        40.8
#> 5          65.5  Morena, PT y PES PRI, PVEM y Nueva Alianza   41.6        59.6
#> 6          62.5 Morena, PT y PVEM            PAN, PRI y PRD   41.4        64.2
```
