# Lektion 40: ArduinoISP

Under den här lektionen ska vi bränna en bootloader på ett ATMega328-chip,
med slutmålet att få en 'bare bone Arduino' (som är nästa lektion).

## 40.1. Ladda upp ISP-koden

![Exemplet 'ArduinoISP'](arduino_ide_example.png)

> Exemplet 'ArduinoISP'

Ladda upp 'ArduinoISP' till en Arduino UNO.

\pagebreak

## 40.2. Anslutning

![Hela kretsen](ansluting_allt.png)

> Hela kretsen

Bygg upp kretsen enligt bilden ovan
eller enligt tabellen nedan.

Sändare|Mottagare
-------|----------
5V     |5V
GND    |GND
10     |RESET
11     |11
12     |12
13     |13

> Kopplingar

Glöm inte: mottagaren ska ha ett löstagbart chip!

\pagebreak

## 40.3. Bränn bootloadern

![Bränn bootloadern](arduino_ide_burn_bootloader.png)

> Bränn bootloadern

- Ställ in 'Programmer' på 'Arduino as ISP' i Arduino IDE
- Klicka på 'Burn Bootloader'

Längst ner ska det inte komma något felmeddelande.

## 40.4. Slutuppgift

Ladda upp en bootloader och övertyga dig om att det funkade.
