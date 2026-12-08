# Lektion 20: Mätning av en servo

Under den här lektionen ska vi mäta en servo!

## 20.1. Att mäta en servo med ett oscilloskop

Koppla en servo till ett oscilloskop, så här:

![Att mäta en servo med ett oscilloskop](maetning_av_en_servo_anslutning.jpg)

Servon har sladdar i olika färger, så här betyder de:

Färg       |Betydelse
-----------|------
Brun, svart|GND
Röd        |5V
Orange, gul|Signal

- röda mätpinnen på servons signalingång
- svarta mätpinnen på servons GND

\pagebreak

Ladda upp följande kod på Arduinon:

```c++
#include <Servo.h>

Servo min_servo;

void setup()
{
  min_servo.attach(9);
}

void loop()
{
  min_servo.write(0);
  delay(1000);
  min_servo.write(180);
  delay(1000);
}
```

Vad visar mätningen?

![Mätning för noll grader](maetning_av_en_servo_0_annotated.png)

![Mätning för 180 grader](maetning_av_en_servo_180_annotated.png)

![Frekvensen ändras](maetning_av_en_servo_frekwens_aendrar_sig.jpg)

\pagebreak

## 20.2. Slutuppgift

Hämta:

- 1 st oscilloskop
- 1 st servo
- sladdar

Läs igenom slutuppgiften först, för du har 5 minuter på dig.

- Steg 1: Be någon att hålla i provet. Den personen får inte hjälpa dig.

- Steg 2: Ta bort alla sladdar. Stäng av oscilloskopet.

Starta en timer och gör följande:

- Steg 3: Visa hur frekvensen på oscilloskopet ändras när Arduinon skickar
  ett meddelande till servon.
