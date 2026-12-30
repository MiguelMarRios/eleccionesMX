# Resultados de una elección

Resultados de una elección

## Usage

``` r
obtener_votos(
  eleccion = "presidencia",
  anio = NULL,
  estado = NULL,
  municipio = NULL,
  nivel = c("municipio", "estado"),
  formato = c("porcentaje", "votos"),
  mensajes = TRUE
)
```

## Arguments

- eleccion:

  `"presidencia"`, `"senadurias"`, `"diputaciones"`, `"gubernatura"`,
  `"diputaciones_locales"` o `"ayuntamientos"`.

- anio:

  Año. Si lo dejas vacío, la más reciente que trae el paquete.

- estado, municipio:

  Nombres o claves, como los escribirías. Vacíos: todo el país.

- nivel:

  `"municipio"` o `"estado"`. Por estado no hay `ganador` ni `margen`,
  porque se suman partidos y no candidaturas.

- formato:

  `"porcentaje"` (del total de votos) o `"votos"`.

- mensajes:

  `FALSE` para que no avise nada.

## Value

Una tabla con una fila por lugar y la `participacion` cuando hay lista
nominal (desde 2006).

## Examples

``` r
obtener_votos("presidencia", 2024, estado = "Edomex")
#>        eleccion anio cvegeo nombre_estado            nombre_municipio morena
#> 1   presidencia 2024  15001        México   Acambay de Ruíz Castañeda   48.2
#> 2   presidencia 2024  15002        México                     Acolman   54.3
#> 3   presidencia 2024  15003        México                      Aculco   50.7
#> 4   presidencia 2024  15004        México      Almoloya de Alquisiras   56.9
#> 5   presidencia 2024  15005        México          Almoloya de Juárez   36.6
#> 6   presidencia 2024  15006        México            Almoloya del Río   48.3
#> 7   presidencia 2024  15007        México                    Amanalco   38.9
#> 8   presidencia 2024  15008        México                    Amatepec   60.6
#> 9   presidencia 2024  15009        México                   Amecameca   54.3
#> 10  presidencia 2024  15010        México                      Apaxco   49.5
#> 11  presidencia 2024  15011        México                      Atenco   51.9
#> 12  presidencia 2024  15012        México                    Atizapán   55.1
#> 13  presidencia 2024  15013        México        Atizapán de Zaragoza   41.2
#> 14  presidencia 2024  15014        México                 Atlacomulco   46.5
#> 15  presidencia 2024  15015        México                    Atlautla   49.3
#> 16  presidencia 2024  15016        México                    Axapusco   45.7
#> 17  presidencia 2024  15017        México                    Ayapango   48.9
#> 18  presidencia 2024  15018        México                    Calimaya   40.5
#> 19  presidencia 2024  15019        México                   Capulhuac   46.4
#> 20  presidencia 2024  15020        México     Coacalco de Berriozábal   47.7
#> 21  presidencia 2024  15021        México            Coatepec Harinas   34.2
#> 22  presidencia 2024  15022        México                  Cocotitlán   53.2
#> 23  presidencia 2024  15023        México                   Coyotepec   61.6
#> 24  presidencia 2024  15024        México                  Cuautitlán   51.0
#> 25  presidencia 2024  15025        México                      Chalco   55.2
#> 26  presidencia 2024  15026        México               Chapa de Mota   49.5
#> 27  presidencia 2024  15027        México                 Chapultepec   41.8
#> 28  presidencia 2024  15028        México                    Chiautla   54.0
#> 29  presidencia 2024  15029        México                 Chicoloapan   53.8
#> 30  presidencia 2024  15030        México                  Chiconcuac   48.4
#> 31  presidencia 2024  15031        México                Chimalhuacán   56.0
#> 32  presidencia 2024  15032        México               Donato Guerra   42.8
#> 33  presidencia 2024  15033        México         Ecatepec de Morelos   50.4
#> 34  presidencia 2024  15034        México                   Ecatzingo   34.6
#> 35  presidencia 2024  15035        México                  Huehuetoca   54.4
#> 36  presidencia 2024  15036        México                  Hueypoxtla   53.3
#> 37  presidencia 2024  15037        México                Huixquilucan   34.3
#> 38  presidencia 2024  15038        México               Isidro Fabela   37.9
#> 39  presidencia 2024  15039        México                  Ixtapaluca   53.2
#> 40  presidencia 2024  15040        México           Ixtapan de la Sal   40.0
#> 41  presidencia 2024  15041        México             Ixtapan del Oro   49.4
#> 42  presidencia 2024  15042        México                  Ixtlahuaca   54.1
#> 43  presidencia 2024  15043        México                   Xalatlaco   54.0
#> 44  presidencia 2024  15044        México                    Jaltenco   55.6
#> 45  presidencia 2024  15045        México                   Jilotepec   50.5
#> 46  presidencia 2024  15046        México                  Jilotzingo   34.2
#> 47  presidencia 2024  15047        México                  Jiquipilco   46.5
#> 48  presidencia 2024  15048        México                  Jocotitlán   51.3
#> 49  presidencia 2024  15049        México                  Joquicingo   43.5
#> 50  presidencia 2024  15050        México                  Juchitepec   60.3
#> 51  presidencia 2024  15051        México                       Lerma   49.4
#> 52  presidencia 2024  15052        México                   Malinalco   36.4
#> 53  presidencia 2024  15053        México              Melchor Ocampo   58.7
#> 54  presidencia 2024  15054        México                     Metepec   33.5
#> 55  presidencia 2024  15055        México               Mexicaltzingo   46.1
#> 56  presidencia 2024  15056        México                     Morelos   51.3
#> 57  presidencia 2024  15057        México         Naucalpan de Juárez   42.8
#> 58  presidencia 2024  15058        México              Nezahualcóyotl   53.0
#> 59  presidencia 2024  15059        México                  Nextlalpan   59.9
#> 60  presidencia 2024  15060        México              Nicolás Romero   52.2
#> 61  presidencia 2024  15061        México                  Nopaltepec   47.8
#> 62  presidencia 2024  15062        México                   Ocoyoacac   47.2
#> 63  presidencia 2024  15063        México                     Ocuilan   45.8
#> 64  presidencia 2024  15064        México                      El Oro   52.3
#> 65  presidencia 2024  15065        México                      Otumba   47.6
#> 66  presidencia 2024  15066        México                  Otzoloapan   29.0
#> 67  presidencia 2024  15067        México                 Otzolotepec   50.2
#> 68  presidencia 2024  15068        México                      Ozumba   51.1
#> 69  presidencia 2024  15069        México                   Papalotla   49.8
#> 70  presidencia 2024  15070        México                      La Paz   54.6
#> 71  presidencia 2024  15071        México                  Polotitlán   37.9
#> 72  presidencia 2024  15072        México                       Rayón   42.6
#> 73  presidencia 2024  15073        México         San Antonio la Isla   45.4
#> 74  presidencia 2024  15074        México     San Felipe del Progreso   48.8
#> 75  presidencia 2024  15075        México San Martín de las Pirámides   52.2
#> 76  presidencia 2024  15076        México            San Mateo Atenco   48.4
#> 77  presidencia 2024  15077        México       San Simón de Guerrero   47.6
#> 78  presidencia 2024  15078        México                 Santo Tomás   51.4
#> 79  presidencia 2024  15079        México     Soyaniquilpan de Juárez   47.6
#> 80  presidencia 2024  15080        México                    Sultepec   38.7
#> 81  presidencia 2024  15081        México                     Tecámac   50.8
#> 82  presidencia 2024  15082        México                   Tejupilco   45.7
#> 83  presidencia 2024  15083        México                   Temamatla   42.8
#> 84  presidencia 2024  15084        México                 Temascalapa   55.5
#> 85  presidencia 2024  15085        México               Temascalcingo   48.4
#> 86  presidencia 2024  15086        México               Temascaltepec   41.4
#> 87  presidencia 2024  15087        México                     Temoaya   47.5
#> 88  presidencia 2024  15088        México                  Tenancingo   44.3
#> 89  presidencia 2024  15089        México            Tenango del Aire   40.8
#> 90  presidencia 2024  15090        México           Tenango del Valle   44.1
#> 91  presidencia 2024  15091        México                  Teoloyucan   57.0
#> 92  presidencia 2024  15092        México                 Teotihuacán   54.3
#> 93  presidencia 2024  15093        México                Tepetlaoxtoc   52.0
#> 94  presidencia 2024  15094        México                  Tepetlixpa   50.3
#> 95  presidencia 2024  15095        México                 Tepotzotlán   54.3
#> 96  presidencia 2024  15096        México                 Tequixquiac   54.8
#> 97  presidencia 2024  15097        México                Texcaltitlán   47.1
#> 98  presidencia 2024  15098        México                 Texcalyacac   46.9
#> 99  presidencia 2024  15099        México                     Texcoco   50.7
#> 100 presidencia 2024  15100        México                    Tezoyuca   54.6
#> 101 presidencia 2024  15101        México               Tianguistenco   49.7
#> 102 presidencia 2024  15102        México                    Timilpan   43.2
#> 103 presidencia 2024  15103        México                 Tlalmanalco   54.4
#> 104 presidencia 2024  15104        México         Tlalnepantla de Baz   44.9
#> 105 presidencia 2024  15105        México                    Tlatlaya   69.2
#> 106 presidencia 2024  15106        México                      Toluca   42.1
#> 107 presidencia 2024  15107        México                    Tonatico   36.8
#> 108 presidencia 2024  15108        México                    Tultepec   56.8
#> 109 presidencia 2024  15109        México                   Tultitlán   55.8
#> 110 presidencia 2024  15110        México              Valle de Bravo   47.2
#> 111 presidencia 2024  15111        México            Villa de Allende   52.4
#> 112 presidencia 2024  15112        México            Villa del Carbón   41.2
#> 113 presidencia 2024  15113        México              Villa Guerrero   25.1
#> 114 presidencia 2024  15114        México              Villa Victoria   42.9
#> 115 presidencia 2024  15115        México                  Xonacatlán   45.7
#> 116 presidencia 2024  15116        México                 Zacazonapan   59.9
#> 117 presidencia 2024  15117        México                   Zacualpan   60.7
#> 118 presidencia 2024  15118        México                Zinacantepec   41.9
#> 119 presidencia 2024  15119        México                 Zumpahuacán   30.5
#> 120 presidencia 2024  15120        México                    Zumpango   54.8
#> 121 presidencia 2024  15121        México          Cuautitlán Izcalli   48.4
#> 122 presidencia 2024  15122        México Valle de Chalco Solidaridad   57.1
#> 123 presidencia 2024  15123        México                    Luvianos   45.0
#> 124 presidencia 2024  15124        México         San José del Rincón   38.7
#> 125 presidencia 2024  15125        México                   Tonanitla   56.6
#>      pan  pri  prd pvem   pt   mc nulos  total lista_nominal           ganador
#> 1    8.0 18.2  0.5  8.1  5.5  8.4   2.9  32624         50600 Morena, PT y PVEM
#> 2    7.2 14.0  1.1  5.2  5.5 10.9   1.8  61886         94589 Morena, PT y PVEM
#> 3    4.2 21.8  0.9  7.3  4.2  8.5   2.3  25622         37262 Morena, PT y PVEM
#> 4    4.6 11.0  0.8  3.8  4.4 10.4   6.3   8100         12655 Morena, PT y PVEM
#> 5    4.2 22.2  1.7 13.2  4.7 14.5   2.8  85809        128892 Morena, PT y PVEM
#> 6    3.7 14.5  2.1 11.0  5.2 13.1   2.1   6869          9565 Morena, PT y PVEM
#> 7    3.1 21.7  1.8  5.5  6.4 18.2   4.1  13976         19899 Morena, PT y PVEM
#> 8    2.3 12.2  1.6  6.0  9.2  4.6   3.5  12952         20526 Morena, PT y PVEM
#> 9    5.1 14.0  0.8  7.2  4.3 12.5   1.8  31642         45830 Morena, PT y PVEM
#> 10   6.9  5.7  0.8 12.3 10.0 13.0   1.8  15822         24117 Morena, PT y PVEM
#> 11   5.3 12.8  0.9  8.1  8.7 10.3   1.9  31235         51970 Morena, PT y PVEM
#> 12   3.3 12.4  0.6  5.3  9.0 12.1   2.2   6752          9823 Morena, PT y PVEM
#> 13  28.2  8.4  1.5  5.3  4.9  8.4   1.9 277270        422224 Morena, PT y PVEM
#> 14   5.1 24.9  0.8  5.0  4.7 10.8   2.0  57340         85268 Morena, PT y PVEM
#> 15   3.5  8.8  3.4 15.4  7.1 10.4   2.0  16151         23911 Morena, PT y PVEM
#> 16   4.5 17.8  4.0  3.8 13.2  8.2   2.6  15699         20322 Morena, PT y PVEM
#> 17   3.9 12.0  5.6  5.0  5.0 17.6   2.0   5271          6833 Morena, PT y PVEM
#> 18  21.1 10.2  1.2  4.9  8.6 11.6   1.8  34706         47226 Morena, PT y PVEM
#> 19   5.0 16.1  1.8  6.4  5.6 16.4   2.3  15508         28816 Morena, PT y PVEM
#> 20  11.9 17.5  1.3  4.9  4.5 10.3   1.6 160413        234074 Morena, PT y PVEM
#> 21   5.9 25.9  1.2  4.9 13.6 10.3   3.8  17790         29974 Morena, PT y PVEM
#> 22   5.2  7.3  2.2  7.5  7.9 15.2   1.5   9539         12887 Morena, PT y PVEM
#> 23   7.9  5.7  0.7  6.2  6.4  9.6   1.9  25389         41540 Morena, PT y PVEM
#> 24  11.7 15.1  1.1  4.8  4.5 10.2   1.5  73938        108369 Morena, PT y PVEM
#> 25   6.1  8.8  1.0 12.5  4.4  9.8   2.0 169698        289757 Morena, PT y PVEM
#> 26  19.5  8.7  0.8  5.0  5.0  9.1   2.3  18320         24056 Morena, PT y PVEM
#> 27   5.8 15.7  0.6 12.1  8.8 13.6   1.6   6648          9678 Morena, PT y PVEM
#> 28   6.7 11.8  1.0  3.8  4.5 16.1   1.9  17259         24263 Morena, PT y PVEM
#> 29   5.5 16.3  1.1  4.9  5.0 11.2   2.0  90316        146641 Morena, PT y PVEM
#> 30  10.1 11.4  2.0  4.6  9.0 12.8   1.5  15421         22280 Morena, PT y PVEM
#> 31   3.9 14.6  1.3  6.0  5.8 10.1   2.3 271314        513122 Morena, PT y PVEM
#> 32   2.6  9.9  9.8 11.4 11.3  7.5   4.7  19839         27361 Morena, PT y PVEM
#> 33   9.7 11.8  1.4  6.5  7.4 10.7   2.1 808465       1293582 Morena, PT y PVEM
#> 34   4.1 22.0  0.5 24.5  2.7  9.4   2.2   5867          7904 Morena, PT y PVEM
#> 35  10.3  4.5  0.8 10.7  6.5 10.0   2.4  67934        116991 Morena, PT y PVEM
#> 36   2.4 12.9  0.7 13.0  5.8  9.7   2.1  24904         34763 Morena, PT y PVEM
#> 37  38.0  6.8  1.7  4.9  4.6  8.0   1.6 154918        219836    PAN, PRI y PRD
#> 38   7.6 14.4  3.3 11.7  5.7 17.4   2.0   6840          9323 Morena, PT y PVEM
#> 39   6.9 11.1  1.1  9.5  5.3 10.9   2.0 224638        377796 Morena, PT y PVEM
#> 40   8.4 23.3  1.5  4.8  4.5 14.1   3.3  19498         29202 Morena, PT y PVEM
#> 41   2.4  9.6  8.3  3.4 19.3  4.6   2.8   4532          5627 Morena, PT y PVEM
#> 42   2.7 20.9  0.5  4.6  4.8 10.1   2.2  86805        121828 Morena, PT y PVEM
#> 43   3.7 12.5  0.7  5.0  8.5 13.8   1.7  12436         20718 Morena, PT y PVEM
#> 44   6.8  9.9  0.8  3.8  7.6 13.9   1.6  14819         21115 Morena, PT y PVEM
#> 45   3.9 20.7  0.6  8.0  4.8  9.4   2.0  54442         74888 Morena, PT y PVEM
#> 46  16.1 14.7  0.8 14.0  5.5 11.9   2.7  13438         17459 Morena, PT y PVEM
#> 47   2.1 21.1  0.8  4.7  7.5 14.6   2.8  40560         58213 Morena, PT y PVEM
#> 48   3.8 20.5  0.5  4.9  5.0 10.5   3.0  38636         53939 Morena, PT y PVEM
#> 49   2.7 13.8  0.8 18.6  4.1 14.1   2.4   8503         11286 Morena, PT y PVEM
#> 50   2.6 14.0  0.8  5.3  6.3  8.9   1.9  14472         19825 Morena, PT y PVEM
#> 51   7.5 19.8  0.7  6.6  4.3  9.6   1.8  87449        123903 Morena, PT y PVEM
#> 52   4.4  8.1  1.9 20.7  4.8 20.0   3.5  15203         21558 Morena, PT y PVEM
#> 53   9.8  6.3  0.8  6.7  5.0 11.0   1.5  30882         46168 Morena, PT y PVEM
#> 54  25.6 18.5  1.5  3.7  5.3 10.3   1.5 144060        198088    PAN, PRI y PRD
#> 55   5.1 20.6  1.0  3.5  5.5 16.7   1.3   7378         10978 Morena, PT y PVEM
#> 56   4.7 16.5  0.7  7.3  5.6 10.6   3.3  18015         25299 Morena, PT y PVEM
#> 57  26.3  9.2  1.5  5.2  4.7  8.2   1.8 461379        710816 Morena, PT y PVEM
#> 58  10.8 10.2  2.0  5.3  5.0 11.6   2.0 566854        878692 Morena, PT y PVEM
#> 59   5.1 10.1  0.9  3.6  5.0 13.4   1.9  25504         37192 Morena, PT y PVEM
#> 60  10.9  9.1  1.8  6.2  6.0 11.5   2.1 189370        313687 Morena, PT y PVEM
#> 61  13.3  9.9  0.5  3.7  5.8 16.3   2.7   6324          8616 Morena, PT y PVEM
#> 62   8.2 12.9  1.0  8.8  4.7 14.7   2.3  39831         55507 Morena, PT y PVEM
#> 63   4.0  9.1  4.3  5.4  8.2 19.4   3.8  16459         23274 Morena, PT y PVEM
#> 64   5.6 20.1  0.7  5.6  5.4  7.9   2.2  20716         29101 Morena, PT y PVEM
#> 65   3.7 17.1  0.7 14.5  5.4  9.2   1.7  20172         29809 Morena, PT y PVEM
#> 66   2.6 27.5  1.9  3.1 26.4  6.9   2.7   2944          4202 Morena, PT y PVEM
#> 67   4.7 18.0  0.7  5.5  5.2 13.7   1.9  42424         65213 Morena, PT y PVEM
#> 68   3.5 10.8  0.7 15.8  3.1 13.4   1.5  15268         22258 Morena, PT y PVEM
#> 69   7.0 22.0  1.0  3.8  3.6 11.3   1.2   3567          4471 Morena, PT y PVEM
#> 70   4.4 17.9  1.2  5.0  5.8  8.7   2.2 131224        214668 Morena, PT y PVEM
#> 71   5.7 26.5  0.9  9.4  7.6  9.9   2.1   8861         12722 Morena, PT y PVEM
#> 72   3.1 15.5  0.5  5.4 15.7 15.4   1.7   7596         10244 Morena, PT y PVEM
#> 73   8.4 13.9  1.0  9.4  5.7 14.6   1.4  14780         20679 Morena, PT y PVEM
#> 74   2.7 27.0  0.7  5.8  5.1  6.5   3.4  68001        103343 Morena, PT y PVEM
#> 75   7.3 14.3  0.6  3.8  4.3 15.3   2.0  15969         22627 Morena, PT y PVEM
#> 76   8.5 17.9  0.9  6.6  4.8 11.2   1.6  55642         75745 Morena, PT y PVEM
#> 77   2.0  6.9 14.2  2.6  4.7 18.0   3.8   4304          5548 Morena, PT y PVEM
#> 78   2.4  9.6 13.6  3.1  5.7 11.5   2.6   5818          7970 Morena, PT y PVEM
#> 79  27.1  6.8  0.6  4.2  3.7  8.4   1.5   9611         11734 Morena, PT y PVEM
#> 80   4.2 19.1  1.7 19.1  4.6  8.1   4.4  12487         20093 Morena, PT y PVEM
#> 81  10.2 15.9  1.1  4.8  4.8 10.4   1.7 254259        380691 Morena, PT y PVEM
#> 82   2.6 26.6  1.5  5.2  5.3  9.6   3.5  37936         61373 Morena, PT y PVEM
#> 83   6.1  8.7  1.1 19.5  4.3 15.5   2.0   8353         12100 Morena, PT y PVEM
#> 84  12.1  7.8  0.8  5.2  6.3  9.9   2.3  22592         32550 Morena, PT y PVEM
#> 85   2.0 17.1  0.8  9.6  9.1 10.2   2.7  35227         53686 Morena, PT y PVEM
#> 86  15.2 12.7  2.1  4.5  4.5 16.4   3.2  18095         26714 Morena, PT y PVEM
#> 87   5.4 20.3  0.9  4.6  4.7 14.0   2.5  46662         78778 Morena, PT y PVEM
#> 88   6.4 11.5  1.2 11.7  5.7 16.7   2.4  46461         77812 Morena, PT y PVEM
#> 89  11.2  8.6  1.1 16.9  6.4 13.0   2.0   7170          9620 Morena, PT y PVEM
#> 90   4.2 12.9  1.2  9.0 12.1 14.3   2.1  41068         66714 Morena, PT y PVEM
#> 91  11.4  6.2  1.0  7.9  5.3  9.4   1.6  46071         71358 Morena, PT y PVEM
#> 92   4.5 19.1  0.8  4.3  6.0  9.0   2.0  34604         49993 Morena, PT y PVEM
#> 93   4.3 16.5  0.7  3.7  7.7 12.6   2.1  16910         24445 Morena, PT y PVEM
#> 94   5.3  6.9  0.7 14.4  3.3 16.2   2.8  10547         15757 Morena, PT y PVEM
#> 95   9.1  6.3  1.0  5.4  6.1 15.5   2.1  46220         67349 Morena, PT y PVEM
#> 96   4.3 11.8  0.7  4.7  4.7 16.8   2.2  20728         30450 Morena, PT y PVEM
#> 97   3.3 11.1  8.2  4.7  5.9 16.5   3.2   9702         13979 Morena, PT y PVEM
#> 98   2.8 10.1  2.8 14.1  4.4 16.1   2.7   3822          4661 Morena, PT y PVEM
#> 99   9.4 14.1  1.6  5.6  4.1 12.3   2.0 135112        220403 Morena, PT y PVEM
#> 100 15.9  6.3  0.9  4.5  6.1  9.6   2.2  23718         36958 Morena, PT y PVEM
#> 101  4.5 15.7  1.2 10.6  5.2 11.0   2.0  42762         62882 Morena, PT y PVEM
#> 102  3.7 33.4  0.5  4.8  4.5  7.2   2.5  11932         14535 Morena, PT y PVEM
#> 103  6.1  9.3  1.2  5.3  6.7 14.9   2.0  26870         40188 Morena, PT y PVEM
#> 104 21.1 12.7  1.5  4.8  4.8  8.3   1.8 391085        568787 Morena, PT y PVEM
#> 105  1.8 12.3  5.0  2.6  3.0  3.2   2.9  17901         25676 Morena, PT y PVEM
#> 106 13.1 19.0  1.3  5.3  4.5 12.7   1.8 482430        719855 Morena, PT y PVEM
#> 107  6.2 22.6  1.5  3.4  6.5 20.3   2.5   7880         11407 Morena, PT y PVEM
#> 108  8.7  7.2  3.2  5.2  5.8 11.2   1.8  85759        132971 Morena, PT y PVEM
#> 109  9.4  9.6  1.2  6.1  5.1 11.0   1.8 242397        385417 Morena, PT y PVEM
#> 110  8.3 23.5  1.3  3.8  4.2  9.3   2.1  43794         59292 Morena, PT y PVEM
#> 111  3.0  9.3 14.4  5.6  5.7  6.4   3.2  25154         38266 Morena, PT y PVEM
#> 112 10.8 22.4  0.6  4.9 10.0  7.5   2.5  26816         38143 Morena, PT y PVEM
#> 113  5.5 12.3  6.4 17.7  4.3 25.2   3.3  29135         48508 Morena, PT y PVEM
#> 114  2.3 35.4  1.0  6.9  4.4  4.3   2.9  52345         76639 Morena, PT y PVEM
#> 115  7.3 11.5  1.0  9.7  6.4 16.4   2.0  34137         48732 Morena, PT y PVEM
#> 116  2.7  7.8  2.2  3.8  5.7 14.7   3.0   3033          4075 Morena, PT y PVEM
#> 117  4.1 13.4  1.1  5.9  6.2  5.2   3.3   7627         11095 Morena, PT y PVEM
#> 118  7.1 20.9  0.9  6.7  5.9 14.1   2.5 101971        153874 Morena, PT y PVEM
#> 119  8.2  9.3  0.5  7.6 27.1 13.2   3.4   9036         13289 Morena, PT y PVEM
#> 120  5.8 12.2  1.3  6.5  6.0 11.3   2.1 101053        181302 Morena, PT y PVEM
#> 121 20.2  8.4  1.3  5.2  5.0  9.6   1.7 299331        431918 Morena, PT y PVEM
#> 122  4.5  7.7  2.9  6.7  8.9  9.9   2.2 167236        282755 Morena, PT y PVEM
#> 123  3.0 19.9  2.0  7.8 11.2  5.9   5.2  13256         22803 Morena, PT y PVEM
#> 124  8.7 20.0  1.4 11.8  5.0 10.2   4.2  41589         75381 Morena, PT y PVEM
#> 125  5.6  8.7  2.2  4.7  6.8 13.3   2.0   7356         10703 Morena, PT y PVEM
#>                  segundo margen pct_ganador participacion
#> 1         PAN, PRI y PRD   35.2        61.9          64.5
#> 2         PAN, PRI y PRD   42.6        64.9          65.4
#> 3         PAN, PRI y PRD   35.2        62.2          68.8
#> 4         PAN, PRI y PRD   48.7        65.1          64.0
#> 5         PAN, PRI y PRD   26.4        54.5          66.6
#> 6         PAN, PRI y PRD   44.3        64.5          71.8
#> 7         PAN, PRI y PRD   24.2        50.8          70.2
#> 8         PAN, PRI y PRD   59.7        75.8          63.1
#> 9         PAN, PRI y PRD   46.0        65.8          69.0
#> 10        PAN, PRI y PRD   58.4        71.8          65.6
#> 11        PAN, PRI y PRD   49.7        68.7          60.1
#> 12        PAN, PRI y PRD   53.1        69.3          68.7
#> 13        PAN, PRI y PRD   13.2        51.4          65.7
#> 14        PAN, PRI y PRD   25.3        56.2          67.2
#> 15        PAN, PRI y PRD   56.1        71.8          67.5
#> 16        PAN, PRI y PRD   36.4        62.8          77.3
#> 17        PAN, PRI y PRD   37.3        58.8          77.1
#> 18        PAN, PRI y PRD   21.6        54.1          73.5
#> 19        PAN, PRI y PRD   35.4        58.4          53.8
#> 20        PAN, PRI y PRD   26.4        57.2          68.5
#> 21        PAN, PRI y PRD   19.7        52.7          59.4
#> 22  Movimiento Ciudadano   53.4        68.6          74.0
#> 23        PAN, PRI y PRD   60.0        74.2          61.1
#> 24        PAN, PRI y PRD   32.5        60.3          68.2
#> 25        PAN, PRI y PRD   56.2        72.1          58.6
#> 26        PAN, PRI y PRD   30.5        59.5          76.2
#> 27        PAN, PRI y PRD   40.6        62.7          68.7
#> 28        PAN, PRI y PRD   42.8        62.3          71.1
#> 29        PAN, PRI y PRD   40.7        63.7          61.6
#> 30        PAN, PRI y PRD   38.6        61.9          69.2
#> 31        PAN, PRI y PRD   48.0        67.8          52.9
#> 32        PAN, PRI y PRD   43.3        65.5          72.5
#> 33        PAN, PRI y PRD   41.4        64.2          62.5
#> 34        PAN, PRI y PRD   35.4        61.9          74.2
#> 35        PAN, PRI y PRD   56.1        71.7          58.1
#> 36        PAN, PRI y PRD   56.1        72.1          71.6
#> 37     Morena, PT y PVEM    2.7        46.5          70.5
#> 38        PAN, PRI y PRD   29.9        55.3          73.4
#> 39        PAN, PRI y PRD   48.8        67.9          59.5
#> 40        PAN, PRI y PRD   16.1        49.3          66.8
#> 41        PAN, PRI y PRD   51.7        72.1          80.5
#> 42        PAN, PRI y PRD   39.2        63.4          71.3
#> 43        PAN, PRI y PRD   50.5        67.5          60.0
#> 44        PAN, PRI y PRD   49.4        66.9          70.2
#> 45        PAN, PRI y PRD   38.1        63.3          72.7
#> 46        PAN, PRI y PRD   22.0        53.7          77.0
#> 47        PAN, PRI y PRD   34.6        58.6          69.7
#> 48        PAN, PRI y PRD   36.3        61.1          71.6
#> 49        PAN, PRI y PRD   48.8        66.1          75.3
#> 50        PAN, PRI y PRD   54.6        71.8          73.0
#> 51        PAN, PRI y PRD   32.3        60.3          70.6
#> 52  Movimiento Ciudadano   42.0        62.0          70.5
#> 53        PAN, PRI y PRD   53.5        70.4          66.9
#> 54     Morena, PT y PVEM    3.0        45.5          72.7
#> 55        PAN, PRI y PRD   28.5        55.1          67.2
#> 56        PAN, PRI y PRD   42.3        64.2          71.2
#> 57        PAN, PRI y PRD   15.6        52.7          64.9
#> 58        PAN, PRI y PRD   40.2        63.2          64.5
#> 59        PAN, PRI y PRD   52.5        68.5          68.6
#> 60        PAN, PRI y PRD   42.6        64.4          60.4
#> 61        PAN, PRI y PRD   33.6        57.3          73.4
#> 62        PAN, PRI y PRD   38.7        60.8          71.8
#> 63  Movimiento Ciudadano   40.0        59.4          70.7
#> 64        PAN, PRI y PRD   36.9        63.3          71.2
#> 65        PAN, PRI y PRD   46.0        67.5          67.7
#> 66        PAN, PRI y PRD   26.5        58.5          70.1
#> 67        PAN, PRI y PRD   37.7        60.9          65.1
#> 68        PAN, PRI y PRD   54.9        69.9          68.6
#> 69        PAN, PRI y PRD   27.3        57.2          79.8
#> 70        PAN, PRI y PRD   42.0        65.5          61.1
#> 71        PAN, PRI y PRD   22.0        55.0          69.7
#> 72        PAN, PRI y PRD   44.5        63.7          74.2
#> 73        PAN, PRI y PRD   37.1        60.5          71.5
#> 74        PAN, PRI y PRD   29.3        59.7          65.8
#> 75        PAN, PRI y PRD   38.0        60.3          70.6
#> 76        PAN, PRI y PRD   32.4        59.7          73.5
#> 77        PAN, PRI y PRD   31.8        55.0          77.6
#> 78        PAN, PRI y PRD   34.7        60.2          73.0
#> 79        PAN, PRI y PRD   21.1        55.6          81.9
#> 80        PAN, PRI y PRD   37.3        62.4          62.1
#> 81        PAN, PRI y PRD   33.2        60.5          66.8
#> 82        PAN, PRI y PRD   25.4        56.1          61.8
#> 83        PAN, PRI y PRD   50.7        66.6          69.0
#> 84        PAN, PRI y PRD   46.2        66.9          69.4
#> 85        PAN, PRI y PRD   47.2        67.1          65.6
#> 86        PAN, PRI y PRD   20.5        50.4          67.7
#> 87        PAN, PRI y PRD   30.2        56.7          59.2
#> 88        PAN, PRI y PRD   42.6        61.6          59.7
#> 89        PAN, PRI y PRD   43.2        64.1          74.5
#> 90        PAN, PRI y PRD   46.9        65.2          61.6
#> 91        PAN, PRI y PRD   51.6        70.2          64.6
#> 92        PAN, PRI y PRD   40.3        64.6          69.2
#> 93        PAN, PRI y PRD   42.1        63.5          69.2
#> 94  Movimiento Ciudadano   51.8        68.0          66.9
#> 95        PAN, PRI y PRD   49.5        65.9          68.6
#> 96  Movimiento Ciudadano   47.5        64.3          68.1
#> 97        PAN, PRI y PRD   35.1        57.7          69.4
#> 98  Movimiento Ciudadano   49.3        65.4          82.0
#> 99        PAN, PRI y PRD   35.3        60.5          61.3
#> 100       PAN, PRI y PRD   42.1        65.1          64.2
#> 101       PAN, PRI y PRD   44.2        65.5          68.0
#> 102       PAN, PRI y PRD   14.9        52.5          82.1
#> 103       PAN, PRI y PRD   49.8        66.4          66.9
#> 104       PAN, PRI y PRD   19.2        54.5          68.8
#> 105       PAN, PRI y PRD   55.7        74.8          69.7
#> 106       PAN, PRI y PRD   18.4        51.9          67.0
#> 107       PAN, PRI y PRD   16.4        46.7          69.1
#> 108       PAN, PRI y PRD   48.7        67.8          64.5
#> 109       PAN, PRI y PRD   46.8        67.0          62.9
#> 110       PAN, PRI y PRD   22.1        55.2          73.9
#> 111       PAN, PRI y PRD   37.1        63.7          65.7
#> 112       PAN, PRI y PRD   22.2        56.1          70.3
#> 113 Movimiento Ciudadano   21.9        47.1          60.1
#> 114       PAN, PRI y PRD   15.5        54.2          68.3
#> 115       PAN, PRI y PRD   42.1        61.8          70.1
#> 116 Movimiento Ciudadano   54.7        69.4          74.4
#> 117       PAN, PRI y PRD   54.2        72.8          68.7
#> 118       PAN, PRI y PRD   25.6        54.5          66.3
#> 119       PAN, PRI y PRD   47.2        65.3          68.0
#> 120       PAN, PRI y PRD   48.0        67.3          55.7
#> 121       PAN, PRI y PRD   28.8        58.7          69.3
#> 122       PAN, PRI y PRD   57.6        72.7          59.1
#> 123       PAN, PRI y PRD   39.1        64.0          58.1
#> 124       PAN, PRI y PRD   25.4        55.5          55.2
#> 125       PAN, PRI y PRD   51.5        68.0          68.7
obtener_votos("diputaciones", 2021, nivel = "estado", formato = "votos")
#>        eleccion anio cve_ent       nombre_estado  morena     pan     pri    prd
#> 1  diputaciones 2021      01      Aguascalientes  128172  228255   46521  14333
#> 2  diputaciones 2021      02     Baja California  491688  162156   63492  16147
#> 3  diputaciones 2021      03 Baja California Sur  100780   95053   12858   3405
#> 4  diputaciones 2021      04            Campeche  170903   22514  108217   4731
#> 5  diputaciones 2021      05            Coahuila  431174  189227  514289  14869
#> 6  diputaciones 2021      06              Colima   90696   32812   42912   3381
#> 7  diputaciones 2021      07             Chiapas  784249   74435  267388  52750
#> 8  diputaciones 2021      08           Chihuahua  400111  482660  163623  16197
#> 9  diputaciones 2021      09    Ciudad de México 1535581 1042706  592453 203015
#> 10 diputaciones 2021      10             Durango  187605  102624  134655  11860
#> 11 diputaciones 2021      11          Guanajuato  485480  847741  244358  44155
#> 12 diputaciones 2021      12            Guerrero  577495   46905  368762 193889
#> 13 diputaciones 2021      13             Hidalgo  453408   87568  289121  35283
#> 14 diputaciones 2021      14             Jalisco  693548  483141  418084  30000
#> 15 diputaciones 2021      15              México 2389610  909703 1772739 228921
#> 16 diputaciones 2021      16           Michoacán  535998  223929  251047 207429
#> 17 diputaciones 2021      17             Morelos  249385  107351   71449  24677
#> 18 diputaciones 2021      18             Nayarit  176605   50355   45427  12967
#> 19 diputaciones 2021      19          Nuevo León  307281  639557  552057  12716
#> 20 diputaciones 2021      20              Oaxaca  757406   83802  353632  69023
#> 21 diputaciones 2021      21              Puebla  868653  498325  423979  72297
#> 22 diputaciones 2021      22           Querétaro  220256  406829  128736   9904
#> 23 diputaciones 2021      23        Quintana Roo  236560   91734   61710  19048
#> 24 diputaciones 2021      24     San Luis Potosí  214279  220144  172592  31940
#> 25 diputaciones 2021      25             Sinaloa  522004   93689  260859  19420
#> 26 diputaciones 2021      26              Sonora  399352  101376  200564  14198
#> 27 diputaciones 2021      27             Tabasco  540670   12247   70655 110024
#> 28 diputaciones 2021      28          Tamaulipas  569946  513160  131149  13584
#> 29 diputaciones 2021      29            Tlaxcala  230074   67494   90928  29736
#> 30 diputaciones 2021      30            Veracruz 1401136  554656  402011 210316
#> 31 diputaciones 2021      31             Yucatán  279906  363113  247783  23925
#> 32 diputaciones 2021      32           Zacatecas  221600   71964  169523  32516
#>      pvem     pt     mc independientes  otros  nulos   total lista_nominal
#> 1   18379  12136  19905              0  27239  16838  512424       1017407
#> 2   27892  27216  51386              0 232344  36377 1109701       2919177
#> 3    8689  17798   9021              0  20277   8455  276568        561648
#> 4    5562   7604  79137              0  10757  10870  420425        668750
#> 5   39003  21747  23278              0  41215  26690 1301992       2262052
#> 6   49941   7234  38021              0  21715   8321  295320        556312
#> 7  436644 153277  67996              0 256181 140040 2235049       3659788
#> 8   38101  25099 113411              0  55861  44203 1340005       2894376
#> 9  122306  89689 146326              0 195177 119944 4052181       7772400
#> 10  31475  18115  29299              0  39785  15190  570943       1332803
#> 11 108969  37833  87815              0 101741  59100 2018792       4583701
#> 12  52457  59800  42881              0  64912  53849 1465523       2563047
#> 13  26620  23047  22749              0  66847  36811 1042006       2239907
#> 14 107578  48079 944558           4097 171864  74881 2978187       6204801
#> 15 337441 131454 328763              0 399663 191028 6695293      12376517
#> 16 127249  99412  68390           9286 130725  79782 1734584       3520443
#> 17  31497  40923  53355              0 171655  38263  789395       1496069
#> 18  24414  26913  74600              0  41258  20186  472952        891494
#> 19  57997  41899 412225              0  56141  53181 2134258       4189684
#> 20  64474 116272  44606              0 129949  65983 1686061       2997797
#> 21 144121 141047 148132              0 237109 117514 2653554       4739921
#> 22  33645   9690  16441              0  45648  27217  898872       1736369
#> 23  32081  19631  22257              0  78695  23207  585962       1322567
#> 24 304822  47029  51378              0 103955  66422 1213625       2068290
#> 25  23215  36606  45842              0  59683  32664 1094494       2252107
#> 26  27105  45642  75991              0  56230  28032  949528       2187614
#> 27  52763  20828  30805              0  64401  27517  930556       1752744
#> 28  32200  36903  44318              0  60005  31514 1433481       2735940
#> 29  24827  39204  24148          30928  74602  33418  645700        973393
#> 30 211457 114801 257170              0 317230 121517 3592520       5979606
#> 31  27040  16330  31620              0  35539  27666 1053286       1660064
#> 32  32714  56549  24590              0  54476  25622  689893       1211037
#>    participacion
#> 1           50.4
#> 2           38.0
#> 3           49.2
#> 4           62.9
#> 5           57.6
#> 6           53.1
#> 7           61.1
#> 8           46.3
#> 9           52.1
#> 10          42.8
#> 11          44.0
#> 12          57.2
#> 13          46.5
#> 14          48.0
#> 15          54.1
#> 16          49.3
#> 17          52.8
#> 18          53.1
#> 19          50.9
#> 20          56.2
#> 21          56.0
#> 22          51.8
#> 23          44.3
#> 24          58.7
#> 25          48.6
#> 26          43.4
#> 27          53.1
#> 28          52.4
#> 29          66.3
#> 30          60.1
#> 31          63.4
#> 32          57.0
```
