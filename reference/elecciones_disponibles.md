# Qué elecciones hay

Qué elecciones hay

## Usage

``` r
elecciones_disponibles()
```

## Value

Una tabla con cada elección, cuántos municipios y estados trae, y qué
parte de los votos quedó en una coalición sin repartir
(`pct_coalicion`).

## Examples

``` r
elecciones_disponibles()
#>                eleccion anio municipios estados    votos pct_coalicion
#> 1           presidencia 1994       2477      32 35622706           0.3
#> 2           presidencia 2000       2477      32 37598989          59.2
#> 3           presidencia 2006       2477      32 41755139          57.6
#> 4           presidencia 2012       2476      32 50283508           0.0
#> 5           presidencia 2018       2477      32 56512557           0.0
#> 6           presidencia 2024       2475      32 59900728           0.0
#> 7            senadurias 1994       2477      32 35428024           0.3
#> 8            senadurias 2000       2477      32 37294017          57.0
#> 9            senadurias 2006       2477      32 41424609          57.8
#> 10           senadurias 2012       2476      32 49946871           0.0
#> 11           senadurias 2018       2477      32 56139099           0.0
#> 12           senadurias 2024       2475      32 59816097           0.0
#> 13         diputaciones 1991       2365      32 24020204           0.0
#> 14         diputaciones 1994       2477      32 35336326           0.4
#> 15         diputaciones 1997       2477      32 30062599           0.0
#> 16         diputaciones 2000       2477      32 37206865          56.9
#> 17         diputaciones 2003       2470      32 26712995          13.7
#> 18         diputaciones 2006       2477      32 41288061          57.2
#> 19         diputaciones 2009       2475      32 34590556           0.0
#> 20         diputaciones 2012       2476      32 49816944           0.0
#> 21         diputaciones 2015       2468      32 39726374           0.0
#> 22         diputaciones 2018       2477      32 55970003           0.0
#> 23         diputaciones 2021       2472      32 48873130           0.0
#> 24         diputaciones 2024       2475      32 59030859           0.0
#> 25          gubernatura 2015        415       8  8729574           1.5
#> 26          gubernatura 2016       1402      13 14926515           4.1
#> 27          gubernatura 2017        183       3  7855792           0.0
#> 28          gubernatura 2018        899       9 23552036           0.0
#> 29          gubernatura 2019        224       2  2370677           0.0
#> 30          gubernatura 2021        657      15 14823542           7.0
#> 31          gubernatura 2022        752       6  5378132          13.6
#> 32          gubernatura 2023        163       2  7712597          43.5
#> 33 diputaciones_locales 2015       1020      17 27205039           0.6
#> 34 diputaciones_locales 2016       1122      11 12865677           5.1
#> 35 diputaciones_locales 2017         58       2  1760938           0.0
#> 36 diputaciones_locales 2018       2358      27 50171031           1.9
#> 37 diputaciones_locales 2019         61       3  1993410           0.0
#> 38 diputaciones_locales 2020         38       1   873449           1.8
#> 39 diputaciones_locales 2021       2423      30 46788442           2.2
#> 40 diputaciones_locales 2022         11       1   542350           0.0
#> 41 diputaciones_locales 2023         38       1  1338487           0.0
#> 42        ayuntamientos 2015       1008      17 27306963           0.7
#> 43        ayuntamientos 2016        548      11  9904504           6.8
#> 44        ayuntamientos 2017        270       3  5017368           0.0
#> 45        ayuntamientos 2018       1614      25 46060185           1.2
#> 46        ayuntamientos 2019         55       3  1794607           0.0
#> 47        ayuntamientos 2020         84       1  1176359           2.6
#> 48        ayuntamientos 2021       1925      30 46701546           1.2
#> 49        ayuntamientos 2022         39       1   684936           0.0
```
