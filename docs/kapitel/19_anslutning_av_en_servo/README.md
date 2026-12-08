# Lektion 19: Anslutning av en servo

Under den här lektionen ska vi ansluta en servo!

## 19.1. Att koppla en servo

![Anslutning av en servo, schematiskt](anslutning_av_en_servo.png)

> Kopplingsschemat

Koppla ihop enligt schemat.
Den röda och den svarta proben ska kopplas till signalgeneratorn.
Anslut Arduinon till en dator.

![Anslutning av en servo, på riktigt](anslutning_av_en_servo_anslutning.jpg)

Servon har sladdar i olika färger, så här betyder de:

Färg       |Betydelse
-----------|------
Brun, svart|GND
Röd        |5V
Orange, gul|Signal

![Anslutning av en servo, sladdar](anslutning_av_en_servo_sladdar.jpg)

På signalgeneratorn:

- ställ in fyrkantsvåg

![Ställ in fyrkantsvåg](anslutning_av_en_servo_signal_generator_block.jpg)

> Ställ in fyrkantsvåg

- ställ in frekvensen på 1k hertz. '1k' betyder 'ett tusen'. Ett tusen hertz
  betyder ett tusen fyrkantsvågor per sekund

![Ställ in frekvensen på 1k hertz](anslutning_av_en_servo_signal_generator_1k.jpg)

> Ställ in frekvensen på 1k hertz

![Signalgeneratorns inställningar](anslutning_av_en_servo_signal_generator.jpg)

Vrid på knappen 'Frequency'.

Vad händer?

\pagebreak

### 19.1. Svar

Servon vrider sig. Beroende på vilken servo du har vrider den sig
t.ex. mellan 250.000 och 750.000.

## 19.2. Slutuppgift

Ta bort alla sladdar.

Läs igenom slutuppgiften först, för du har 5 minuter på dig.

- Steg 1: Be någon att hålla i provet. Den personen får inte hjälpa dig.

Starta en timer och gör följande:

- Steg 2: Koppla ihop kretsen
- Steg 3: Styr servon med signalgeneratorn
- Steg 4: Visa värdet när servon har styrts så långt som möjligt till vänster (moturs)
- Steg 5: Visa värdet när servon har styrts så långt som möjligt till höger (medurs)
