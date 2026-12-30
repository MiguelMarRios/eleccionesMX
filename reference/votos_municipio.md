# Votos por municipio, 1991 a 2024

Una fila por elección, año y municipio.

## Usage

``` r
votos_municipio
```

## Format

Una tabla con `eleccion`, `anio`, `cvegeo`, los votos de cada partido
(`morena`, `pan`, `pri`, `prd`, `pvem`, `pt`, `mc`), `independientes`,
`otros`, `coalicion`, `nulos`, `total`, `lista_nominal`, `ganador` y
`segundo` (candidatura con su coalición), `margen` (puntos entre el
primero y el segundo) y `pct_ganador`. Un partido que no compitió con
emblema propio queda vacío. `total` es el del acta: puede pasar por unos
cuantos votos a la suma de los partidos.

## Source

Instituto Nacional Electoral, resultados de las elecciones federales y
locales.
