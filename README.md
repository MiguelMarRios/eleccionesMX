# eleccionesMX <a href="https://github.com/MiguelMarRios/eleccionesMX"><img src="man/figures/logo.png" align="right" height="139" alt="eleccionesMX" /></a>

English \| [Español](README.es.md)

Mexican election results by municipality, ready to use: 49 elections from 1991 to 2024. Function names, columns and messages are in Spanish.

<img src="man/figures/ejemplo.png" width="620" alt="Participación por municipio en 2024">

## Installation

``` r
pak::pak("MiguelMarRios/eleccionesMX")
```

## How it works

``` r
library(eleccionesMX)

elecciones_disponibles()
d <- obtener_votos("presidencia", 2024, estado = "Edomex")
calcular_competencia(d)
comparar_votos("presidencia", 2018, 2024, "participacion", estado = "Edomex")
historia_votos("presidencia", estado = "Edomex", municipio = "Toluca")
mapa_votos(d, "participacion")
```

## What to keep in mind

- Votes for coalitions that ran under a single emblem are in `coalicion` and cannot be split between parties. This matters most in 2000, 2003 and 2006 and in some local elections; the package warns you.
- The 2024 local elections are not included.
- It has no personal data and treats every party the same way.
- It is independent: not an official tool of the electoral authority (INE). Cite INE as the source.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the [AGPL-3](LICENSE.md): keep the author's credit, and if you distribute a tool built on this code, or offer it online, publish its source code under the same licence.
- **Closed products:** if you do not want to publish your code, write to p42538@correo.uia.mx for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them too.

If you use it in an article, report, map, class or news story, cite it as:

> Martínez Ríos, M. Á. (2026). *eleccionesMX: Resultados electorales de México por municipio, 1991 a 2024* (version 0.1.1). https://github.com/MiguelMarRios/eleccionesMX

Cite the institution that produced the data too.
