# Lektion 31: Användning av NeoPixels

Under den här lektionen gör vi Blink med NeoPixels.

![FLORAbrella, ett paraply med NeoPixels](florabrella-led-umbrella-with-ne.jpg)

> FLORAbrella, ett paraply med NeoPixels

\pagebreak

## 31.1. Att installera biblioteket

Försök att ladda upp följande kod till Arduinon:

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

void loop()
{
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(32, 0, 0));
  pixlar.show();
  delay(1000);
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(0, 0, 0));
  pixlar.show();
  delay(1000);
}
```

![Smiley med fluga](EmojiBowtie.png) | Den här koden liknar koden i lektion 1
:-------------:|:----------------------------------------:

\pagebreak

Kanske får du ett felmeddelande,
`Adafruit_Neopixel.h: no such file or directory`:

![Felmeddelande `Adafruit_Neopixel.h: no such file or directory`](library_missing.png)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`#include <Adafruit_NeoPixel.h>`|'Ladda biblioteket för att använda NeoPixlar'

\pagebreak

Lösningen är att installera biblioteket för att använda NeoPixlar.

Klicka på 'Tools | Manage libraries':

![Klicka på 'Tools | Manage libraries'](click_tools_manage_libraries.png)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:--------------:|:----------------------------------------:
Tools           | Verktyg
Manage libraries| Hantera bibliotek

\pagebreak

Leta efter 'Adafruit NeoPixel' och klicka på 'Install':

![Leta efter 'Adafruit NeoPixel' och klicka på 'Install'](install_library.png)

Ladda upp koden. Nu bör den funka!

\pagebreak

## 31.2. Anslutning och första intryck av koden

![Krets 31.2](neo_pixel_1_connect.png)

Anslut en Arduino till NeoPixels så här:

Stift NeoPixels | Stift Arduino
----------------|--------------
GND             | GND
5V              | 5V
DIN             | 6

Vad ser du? Och vad gissar du att den nya koden betyder?

\pagebreak

### 31.2. Svar

Den första lysdioden blinkar.

<!-- Images of emojis from https://github.com/ikatyang/emoji-cheat-sheet -->

Steg|Hur det ser ut
----|--------------
1   |![:red_circle:](EmojiRedCircle.png)
2   |![:black_circle:](EmojiBlackCircle.png)

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`Adafruit_NeoPixel pixlar = Adafruit_NeoPixel(...)`|'Kära dator, skapa ett NeoPixel-objekt'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`Adafruit_NeoPixel(antal_pixlar, ..., ....)`|'Mina NeoPixlar har så här många lysdioder'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`Adafruit_NeoPixel(..., stift_neopixlar, ...)`|'Mina NeoPixlar är kopplade till Arduinon med det här stiftet'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`Adafruit_NeoPixel(..., ..., NEO_GRB + NEO_KHZ800)`|'Mina NeoPixlar är av den här typen'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`pixlar.begin()`|'Kära dator, låt Arduinon och NeoPixlarna lära känna varandra'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`pixlar.setPixelColor(0, ...)`|'Kära dator, ställ in färgen på den nollte lysdioden'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`Adafruit_NeoPixel::Color(32, 0, 0)`|'Kära dator, färgen är röd'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:------------------------------------------------:
`pixlar.show()`|'Kära dator, låt lysdioderna visa sina färger.'

![Smiley med solglasögon](EmojiSunglasses.png) | Har du glömt hur ljusfärger blandas? Se figuren nedan
:-------------:|:----------------------------------------:

![Färgcirkeln](faergcirkel.png)

> Färgcirkeln. Här kan du se att gult är en blandning av rött och grönt.

Färg  |Röd|Grön|Blå
------|---|----|----
Röd   |32 |0   |0
Gul   |32 |32  |0
Blå   |0  |0   |32

\pagebreak

## 31.3. Att blinka två lysdioder

Nu blinkar den första lysdioden i koden.

Ändra nu koden så att den andra lysdioden lyser
grönt när den röda lysdioden är släckt.

Steg|Hur det ska se ut
----|--------------------------------------------------
1   |![:red_circle:](EmojiRedCircle.png) ![:black_circle:](EmojiBlackCircle.png)
2   |![:black_circle:](EmojiBlackCircle.png) ![:green_circle:](EmojiGreenCircle.png)

\pagebreak

### 31.3. Svar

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

void loop()
{
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(32, 0, 0));
  pixlar.setPixelColor(1, Adafruit_NeoPixel::Color(0 , 0, 0));
  pixlar.show();
  delay(1000);
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(0, 0 , 0));
  pixlar.setPixelColor(1, Adafruit_NeoPixel::Color(0, 32, 0));
  pixlar.show();
  delay(1000);
}
```

\pagebreak

## 31.4. Att blinka tre lysdioder

Nu blinkar de två första lysdioderna i koden.

Ändra nu koden så att en tredje lysdiod lyser blått.

Steg|Hur det ska se ut
----|--------------------------------------------------
1   |![:red_circle:](EmojiRedCircle.png) ![:black_circle:](EmojiBlackCircle.png) ![:black_circle:](EmojiBlackCircle.png)
2   |![:black_circle:](EmojiBlackCircle.png) ![:green_circle:](EmojiGreenCircle.png) ![:black_circle:](EmojiBlackCircle.png)
3   |![:black_circle:](EmojiBlackCircle.png) ![:black_circle:](EmojiBlackCircle.png) ![:blue_circle:](EmojiBlueCircle.png)

\pagebreak

### 31.4. Svar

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

void loop()
{
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(32, 0, 0));
  pixlar.setPixelColor(1, Adafruit_NeoPixel::Color(0 , 0, 0));
  pixlar.setPixelColor(2, Adafruit_NeoPixel::Color(0 , 0, 0));
  pixlar.show();
  delay(1000);
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(0, 0 , 0));
  pixlar.setPixelColor(1, Adafruit_NeoPixel::Color(0, 32, 0));
  pixlar.setPixelColor(2, Adafruit_NeoPixel::Color(0, 0 , 0));
  pixlar.show();
  delay(1000);
  pixlar.setPixelColor(0, Adafruit_NeoPixel::Color(0, 0, 0));
  pixlar.setPixelColor(1, Adafruit_NeoPixel::Color(0, 0, 0));
  pixlar.setPixelColor(2, Adafruit_NeoPixel::Color(0, 0, 32));
  pixlar.show();
  delay(1000);
}
```

\pagebreak

## 31.5. Att tända fler pixlar

Koden här nedanför tänder alla pixlar en i taget.

```c++
#include <Adafruit_NeoPixel.h>

const int stift_neopixlar = 6;
const int antal_pixlar = 8;
int vilken_led = 0;

Adafruit_NeoPixel pixlar = Adafruit_NeoPixel(
  antal_pixlar,
  stift_neopixlar,
  NEO_GRB + NEO_KHZ800
);

void setup()
{
  pixlar.begin();
}

void loop()
{
  pixlar.setPixelColor(vilken_led, Adafruit_NeoPixel::Color(32, 0, 0));
  pixlar.show();
  delay(100);
  vilken_led = vilken_led + 1;
}
```

Ändra koden så att den gör lysdioderna blå i stället.

\pagebreak

### 31.5. Svar

Det finns bara en skillnad:

```c++
pixlar.setPixelColor(vilken_led, Adafruit_NeoPixel::Color(32, 0, 0));
```

blir

```c++
pixlar.setPixelColor(vilken_led, Adafruit_NeoPixel::Color(0, 0, 32));
```

## 31.6. Blått är med

Använd nu inte värdet `32` för blått, utan `vilken_led`. Vad ser du?

\pagebreak

### 31.6. Svar

Koden ändras från ...

```c++
pixlar.setPixelColor(vilken_led, Adafruit_NeoPixel::Color(0, 0, 32));
```

till den här:

```c++
pixlar.setPixelColor(vilken_led, Adafruit_NeoPixel::Color(0, 0, vilken_led));
```

Eftersom koden blir för lång skriver man den på flera rader:

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(0, 0, vilken_led)
);
```

Du ser nu att lysdioderna lyser från mörkblått till mer och mer ljusblått.

## 31.7. Rött är med

Använd nu inte värdet `0` för rött, utan `32 - vilken_led`. Vad ser du?

\pagebreak

### 31.7. Svar

Koden ändras från:

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(0, 0, vilken_led)
);
```

till

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(32 - vilken_led, 0, vilken_led)
);
```

Du ser nu att den blå delen av ljuset fortfarande blir starkare.
Men nu ser du också att den röda delen av ljuset börjar starkt
och blir svagare och svagare.
Tillsammans blir färgen magenta.

## 31.8. Rött ökar

I stället för att alltid använda `vilken_led`
kan vi också använda en ny variabel: `roed_vaerde`.
Skapa en ny variabel, av typen "int", med namnet `roed_vaerde` och initialvärdet noll.
Använd `roed_vaerde` där
du bestämmer det röda värdet på en lysdiod.
Låt `roed_vaerde` öka med 1 varje gång.

\pagebreak

### 31.8. Svar

För att lägga till variabeln `roed_vaerde`
ändras koden från


```c++
int vilken_led = 0;
```

till

```c++
int vilken_led = 0;
int roed_vaerde = 0;
```

För att använda den, ändra från ...

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(32 - vilken_led, 0, vilken_led)
);
```

till ...

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(roed_vaerde, 0, vilken_led)
);
```

För att öka rödvärdet, ändra koden från ...

```c++
vilken_led = vilken_led + 1;
```

till ...

```c++
vilken_led = vilken_led + 1;
roed_vaerde = roed_vaerde + 1;
```

## 31.9. Blått minskar

I stället för att alltid använda `vilken_led`
kan vi också använda en ny variabel: `blaa_vaerde`.
Skapa en ny variabel, av typen `int`, med namnet `blaa_vaerde` och initialvärdet 32.
Använd `blaa_vaerde` där du bestämmer det blå värdet på en lysdiod.
Låt `blaa_vaerde` minska med 1 varje gång.

\pagebreak

### 31.9. Svar

För att lägga till variabeln `blaa_vaerde`
med initialvärdet `32`,
ändras koden från ...


```c++
int roed_vaerde = 0;
```

till ...

```c++
int roed_vaerde = 0;
int blaa_vaerde = 32;
```


För att använda den, ändra från ...

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(roed_vaerde, 0, vilken_led)
);
```

till ...

```c++
pixlar.setPixelColor(
  vilken_led,
  Adafruit_NeoPixel::Color(roed_vaerde, 0, blaa_vaerde)
);
```

För att minska blåvärdet, ändra koden från ...

```c++
roed_vaerde = roed_vaerde + 1;
```

till ...

```c++
roed_vaerde = roed_vaerde + 1;
blaa_vaerde = blaa_vaerde - 1;
```

## 31.10. Pixlar loopar

Vårt program går nu igenom alla lysdioder bara en gång.
Använd en `if`-sats: om `vilken_led` är större än `antal_pixlar`,
så ska `vilken_led` bli noll igen.

\pagebreak

### 31.10. Svar

Koden ändras från ...

```c++
if (vilken_led > antal_pixlar) vilken_led = 0;
```

till ...

```c++
blaa_vaerde = blaa_vaerde - 1;
if (vilken_led > antal_pixlar) vilken_led = 0;
```

## 31.11. Rött loopar

I vårt program blir rödvärdet nu större än 32.
Använd en `if`-sats: om det röda värdet är större än 32,
så ska det röda värdet bli noll.

\pagebreak

### Svar

Koden ändras från ...

```c++
if (vilken_led > antal_pixlar) vilken_led = 0;
```

till ...

```c++
if (vilken_led > antal_pixlar) vilken_led = 0;
if (roed_vaerde > 32) roed_vaerde = 0;
```

## 31.12. Blått loopar

I vårt program går blåvärdet nu under noll,
även om det inte gör något i praktiken.
Använd en `if`-sats: om det blå värdet är mindre än noll,
så ska det blå värdet bli 32.

\pagebreak

### 31.12. Svar

Koden ändras från ...

```c++
if (roed_vaerde > 32) roed_vaerde = 0;
```

till ...

```c++
if (roed_vaerde > 32) roed_vaerde = 0;
if (blaa_vaerde < 0) blaa_vaerde = 32;
```

## 31.13. Slutuppgift

Skapa en ny variabel `groent_vaerde`, som bestämmer det gröna värdet
för lysdioderna.
Det ska hela tiden öka med två (i stället för med ett).
Om värdet är över 32 måste det bli noll igen.

<!--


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
int roed_vaerde = 0;
int blaa_vaerde = 32;
int groent_vaerde = 0;

void loop()
{
  pixlar.setPixelColor(
   vilken_led, 
   Adafruit_NeoPixel::Color(
     roed_vaerde, 
     groent_vaerde,
     blaa_vaerde
    )
  );
  pixlar.show();
  delay(100);
  vilken_led = vilken_led + 1;
  roed_vaerde = roed_vaerde + 1;
  blaa_vaerde = blaa_vaerde - 1;
  groent_vaerde = groent_vaerde + 2;
  if (vilken_led > antal_pixlar) vilken_led = 0;
  if (roed_vaerde > 32) roed_vaerde = 0;
  if (groent_vaerde > 32) groent_vaerde = 0;
  if (blaa_vaerde < 0) blaa_vaerde = 32;
}

-->
