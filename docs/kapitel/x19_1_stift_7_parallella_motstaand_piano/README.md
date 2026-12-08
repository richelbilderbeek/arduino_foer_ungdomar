# Lektion 19: Piano med 1 stift och 7 parallella motstånd

I den här lektionen ska vi bygga ett enkelt piano som använder 1 stift och 7 parallella motstånd.

Vi bygger pianot steg för steg och testar varje steg för sig.

Vi har redan sett hur man läser av knappar i lektionshäfte 2, sidan 16.
Vi har redan sett hur man spelar upp ett ljud i lektionshäfte 3, sidan 17.

![Piano](18_frequenties.png) | Vi börjar med mittentangenten, med frekvensen 247. Sedan lägger vi till 3 tangenter till vänster. Sedan lägger vi till 3 tangenter till höger. Frekvenserna finns på den här bilden.
:-------------:|:----------------------------------------:

![Bild](19_parallel-universes.jpg)

> I lektion 231763256 kommer vi att göra ett piano med parallella universum!

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Anslutningsuppgift 1

Anslut den första knappen enligt bilden. Sätt knappen i mitten av ditt kopplingsdäck!

![Bild](19_fig_1_bb.png)

> Lösning 1

![Smiley med solglasögon](EmojiSunglasses.png) | 'Pull Down'-motståndet ser till att stift 2 är anslutet till GND när knappen inte trycks in
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Kod för uppgift 1

Ladda upp den här koden till din Arduino:

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(piano_pin));
  if (analogRead(piano_pin) > 510)
  {
    tone(speaker_pin, 247);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

![Smiley med solglasögon](EmojiSunglasses.png) | '>' betyder 'större än'. Värdet på `A0` är aldrig exakt ett visst tal. I den seriella monitorn läser vi av talet som motsvarar knappen, och sedan testar vi mot ett tal som ligger strax under det.
:-------------:|:----------------------------------------:

Får du ett ljud när du trycker på knappen? Då kan du gå vidare till uppgift 2.

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Uppgift 2

Anslut en andra knapp **till vänster** om den första, med två parallellkopplade motstånd framför sig [alltså 5k], se bilden.

![parallell](parallell.png) | Två 10k-motstånd parallellt ger ett motstånd på 5k.
:-------------:|:----------------------------------------:

![serie](serie.png) | Två 10k-motstånd i serie ger ett motstånd på 20k.
:-------------:|:----------------------------------------:

![Bild](19_fig_2_bb.png)

> Kretsen för uppgift 2

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Det nya värdet är högre än värdet för den första knappen. Den nya if-satsen ska därför komma först.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

Använd den här koden:

![tänk](EmojiThinking.png) | Behöver du skriva in hela koden igen?
:-------------:|:----------------------------------------:

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  const int sensorValue = analogRead(piano_pin);
  Serial.println(sensorValue);
  if (sensorValue > 680)
  {
    tone(speaker_pin, 220);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
  else if (sensorValue > 510)
  {
    tone(speaker_pin, 247);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Uppgift 3

Bygg nu en tredje tangent, till vänster om den förra.

Använd nu 3 parallella motstånd.

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Lösning 3

![Bild](19_fig_3_bb.png)

> Lösning 3

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  const int sensorValue = analogRead(piano_pin);
  Serial.println(sensorValue);
  if (sensorValue > 820)
  {
    tone(speaker_pin, 196);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
  else if (sensorValue > 680)
  {
    tone(speaker_pin, 220);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
  else if (sensorValue > 510)
  {
    tone(speaker_pin, 247);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Uppgift 4

Bygg nu en fjärde tangent, till vänster om den förra.

Använd nu 4 parallella motstånd.

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Lösning 4

![Bild](19_fig_4_bb.png)

> Lösning 4

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  //... vorige code hier
  else if (sensorValue > 510)
  {
    tone(speaker_pin, 247);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Uppgift 5

Bygg nu den 5:e tangenten till höger om de tidigare tangenterna. Använd nu inte parallella motstånd, utan 2 motstånd på 10k Ohm kopplade i serie.

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

Kretsen kommer att se ut så här:

![Bild](19_fig_5_bb.png)

> Krets för uppgift 5

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Lösning 5

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  //... vorige code hier
  else if (sensorValue > 310)
  {
    tone(speaker_pin, 262);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

![Bild](19_5ive.jpeg)

> Nu kan alla medlemmar i det framgångsrika pojkbandet 5ive spela på var sin tangent på ditt piano!

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Uppgift 6

Bygg nu den 6:e tangenten till höger om de tidigare tangenterna. Använd inte heller här parallella motstånd, utan 3 motstånd på 10k Ohm kopplade i serie.

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

Kretsen kommer att se ut så här:

![Bild](19_fig_6_bb.png)

> Krets för uppgift 6

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Lösning 6

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(piano_pin, INPUT);
  Serial.begin(9600);
}

void loop()
{
  //... vorige code hier
  else if (sensorValue > 210)
  {
    tone(speaker_pin, 294);
    delay(250);
    noTone(speaker_pin);
    delay(250);
  }
}
```

![Bild](19_hexapod.jpg)

> Insekter (Hexapoda) har sex ben och kan nu spela med ett ben per tangent på ditt piano!

\pagebreak

## Lektion 19: Piano med 1 stift och 7 parallella motstånd: Slutuppgift

Gör klart ett piano med sju tangenter genom att lägga till den sjunde knappen till höger. Använd nu 4 motstånd på 10 kOhm kopplade i serie.

![tänk](EmojiThinking.png) | Använd den seriella monitorn för att ta reda på värdet för den nya knappen.
:-------------:|:----------------------------------------:

![tänk](EmojiThinking.png) | Vilken frekvens får den nya knappen?
:-------------:|:----------------------------------------:

![Bild](19_wibi_soerjadi.png)

> Wibi Soerjadi använder oftast fler än sju fingrar
