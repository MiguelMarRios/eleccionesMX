# Comparar dos elecciones del mismo tipo

Comparar dos elecciones del mismo tipo

## Usage

``` r
comparar_votos(
  eleccion,
  de,
  a,
  que = "participacion",
  estado = NULL,
  municipio = NULL,
  nivel = c("municipio", "estado")
)
```

## Arguments

- eleccion:

  Tipo de elección, como en
  [`obtener_votos()`](https://miguelmarrios.github.io/eleccionesMX/reference/obtener_votos.md).

- de, a:

  Los dos años.

- que:

  Un partido (`"morena"`, `"pan"`, ...), `"participacion"` o `"nulos"`.

- estado, municipio:

  Nombres o claves, como los escribirías. Vacíos: todo el país.

- nivel:

  `"municipio"` o `"estado"`. Por estado no hay `ganador` ni `margen`,
  porque se suman partidos y no candidaturas.

## Value

Una tabla con el porcentaje en cada año y el `cambio` en puntos. Sólo
lugares con las dos elecciones.

## Examples

``` r
comparar_votos("presidencia", 2018, 2024, "participacion", nivel = "estado")
#>    cve_ent       nombre_estado participacion_2018 participacion_2024 cambio
#> 1       29            Tlaxcala               66.5               71.0    4.5
#> 2       11          Guanajuato               53.2               56.9    3.7
#> 3       05            Coahuila               63.6               65.8    2.2
#> 4       19          Nuevo León               55.8               57.2    1.4
#> 5       01      Aguascalientes               59.4               60.5    1.1
#> 6       09    Ciudad de México               70.6               70.2   -0.4
#> 7       18             Nayarit               57.1               56.7   -0.4
#> 8       22           Querétaro               64.7               63.9   -0.8
#> 9       26              Sonora               51.9               51.1   -0.8
#> 10      13             Hidalgo               65.7               64.7   -1.0
#> 11      14             Jalisco               59.2               58.2   -1.0
#> 12      08           Chihuahua               54.4               53.2   -1.2
#> 13      24     San Luis Potosí               63.6               62.3   -1.3
#> 14      10             Durango               57.2               55.5   -1.7
#> 15      21              Puebla               68.4               65.9   -2.5
#> 16      31             Yucatán               75.4               72.7   -2.7
#> 17      16           Michoacán               58.6               55.8   -2.8
#> 18      15              México               67.9               64.8   -3.1
#> 19      03 Baja California Sur               58.7               55.3   -3.4
#> 20      17             Morelos               67.1               63.6   -3.5
#> 21      23        Quintana Roo               60.2               56.5   -3.7
#> 22      02     Baja California               52.6               48.7   -3.9
#> 23      25             Sinaloa               60.6               56.2   -4.4
#> 24      32           Zacatecas               65.3               60.7   -4.6
#> 25      06              Colima               64.2               59.0   -5.2
#> 26      28          Tamaulipas               62.1               56.9   -5.2
#> 27      04            Campeche               70.0               64.6   -5.4
#> 28      30            Veracruz               66.0               60.3   -5.7
#> 29      12            Guerrero               64.2               58.4   -5.8
#> 30      07             Chiapas               68.5               62.6   -5.9
#> 31      20              Oaxaca               67.3               60.4   -6.9
#> 32      27             Tabasco               71.1               61.4   -9.7
```
