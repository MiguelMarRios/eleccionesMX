# eleccionesMX <a href="https://github.com/MiguelMarRios/eleccionesMX"><img src="man/figures/logo.png" align="right" height="139" alt="eleccionesMX" /></a>

[English](README.md) \| Español

Resultados electorales de México por municipio, listos para usar: 49 elecciones de 1991 a 2024.

<img src="man/figures/ejemplo.png" width="620" alt="Participación por municipio en 2024">

## Instalación

``` r
pak::pak("MiguelMarRios/eleccionesMX")
```

## Cómo funciona

``` r
library(eleccionesMX)

elecciones_disponibles()
d <- obtener_votos("presidencia", 2024, estado = "Edomex")
calcular_competencia(d)
comparar_votos("presidencia", 2018, 2024, "participacion", estado = "Edomex")
historia_votos("presidencia", estado = "Edomex", municipio = "Toluca")
mapa_votos(d, "participacion")
```

## Qué tener en cuenta

- Los votos de coaliciones con un solo emblema están en `coalicion` y no se pueden repartir entre los partidos. Pesa sobre todo en 2000, 2003 y 2006 y en algunas locales; el paquete te avisa.
- Las elecciones locales de 2024 no están.
- No trae datos de personas y trata igual a todos los partidos.
- Es independiente: no es una herramienta oficial del INE. Cita al INE como fuente.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado, con la licencia [AGPL-3](LICENSE.md): conserva el crédito del autor y, si distribuyes una herramienta hecha con este código o la ofreces por internet, publica su código con la misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a p42538@correo.uia.mx para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *eleccionesMX: Resultados electorales de México por municipio, 1991 a 2024* (versión 0.1.1). https://github.com/MiguelMarRios/eleccionesMX

Cita también a la institución que produjo los datos.
