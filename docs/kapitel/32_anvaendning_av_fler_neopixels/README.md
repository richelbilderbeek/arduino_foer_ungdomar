# Lektion 32: Användning av fler NeoPixels

Det fina med NeoPixels är att man lätt kan koppla ihop dem.
Under den här lektionen gör vi just det.

## 32.1. Att koppla fler NeoPixlar

Koppla NeoPixlar till din Arduino:

![En rad NeoPixlar kopplad till en Arduino](anvaendning_av_fler_neopixels_schematic_1.png)

\pagebreak

Det fina med NeoPixlar är att man kan koppla NeoPixlar
till fler NeoPixlar. Koppla in en rad NeoPixlar till.

![Två rader NeoPixlar kopplade till en Arduino](anvaendning_av_fler_neopixels_schematic_2.png)

\pagebreak

## 32.2. Att använda fler NeoPixlar

Ladda upp den här koden:

```c++
#include <Adafruit_NeoPixel.h>

const int stift_neopixlar = 6;
const int antal_pixlar = 8;

Adafruit_NeoPixel pixlar = Adafruit_NeoPixel(
  antal_pixlar,
  stift_neopixlar,
  NEO_GRB + NEO_KHZ800
);

void setup()
{
  pixlar.begin();
}

int vilken_led = 0;

void loop()
{
  pixlar.setPixelColor(
   vilken_led, 
   Adafruit_NeoPixel::Color(255, 255, 255)
  );
  pixlar.show();
  delay(1000);
  vilken_led = vilken_led + 1;
  if (vilken_led > antal_pixlar) vilken_led = 0;
}
```

Ändra koden så att alla NeoPixlar används.

\pagebreak

### 32.2. Svar

Raden som måste ändras är:

```c++
const int antal_pixlar = 8;
```

Ändra talet till så många pixlar som det finns.

## 32.3. Att mäta ström

Elektricitet har flera egenskaper.
En av dem är **hur många** elektroner (som är små partiklar)
som flödar genom kretsen.
Det är just det vi ska mäta: vi ska mäta **strömstyrka**.
Strömstyrka mäts i **ampere**, med symbolen **A**.
Man kan säga 'Min laptop använder 13 ampere'
eller 'En Arduino kan använda högst 0,2 A'.

För att mäta strömstyrkan måste multimetern vara en del av kretsen.
Därför har multimetern en tredje ingång just för det.

\pagebreak

Koppla in multimetern i kretsen så här:

![Koppla multimetern i kretsen](anvaendning_av_fler_neopixels_schematic_3.png)

Ställ multimetern i rätt läge: ett A (för ampere) med två raka linjer
ovanför:

![Multimetern i rätt läge](anvaendning_av_fler_neopixels_correct_multimeter_setting.png)

Slå på Arduinon och kör programmet.

\pagebreak

## 32.4. Slutuppgift

Be någon att vara domare. Svara på de här frågorna för hen:

- Hur mycket ström använder varje NeoPixel?
- Om en Arduino kan använda högst 0,2 A,
  hur många NeoPixlar kan man koppla till en Arduino?
- Har du kopplat för många NeoPixlar till Arduinon?

Visa eller berätta om dina beräkningar.
