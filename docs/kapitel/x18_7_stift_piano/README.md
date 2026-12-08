# Lektion 18: 7-stiftspiano

I den här lektionen ska vi bygga ett enkelt piano som använder 7 stift.

![Ett piano](18_pino.jpg)

> Ett piano

\pagebreak

## Lektion 18: 7-stiftspiano: Uppgift 1

Koppla enligt figuren 'Ett stift'.

![Ett stift](18_7_pin_piano_1.png)

Ladda upp den här koden till din Arduino:

```c++
const int speaker_pin = 8;
const int pin_1 = 2;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(pin_1, INPUT);
}

void loop()
{
  if (digitalRead(pin_1) == LOW)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
}
```

Vi bygger ett piano. Det här är den första tangenten, med en tonhöjd på 175 Hertz.
Men det finns ett fel i koden! Rätta koden.

\pagebreak

## Lektion 18: 7-stiftspiano: Lösning 1

```c++
const int speaker_pin = 8;
const int pin_1 = 2;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(pin_1, INPUT);
}

void loop()
{
  if (digitalRead(pin_1) == HIGH)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
}
```

![Smiley med fluga](EmojiBowtie.png) | Ah, `LOW` ska vara `HIGH` vid `digitalRead`!
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Om koden *fungerade* har du kastat om GND och 5V
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 18: 7-stiftspiano: Uppgift 2

Bygg en andra tangent på stift 3.
Den behöver också ett eget motstånd.
Den ska ha en tonhöjd på 196 Hertz.

![Smiley med fluga](EmojiBowtie.png) | Att bygga en andra knapp går till precis som med den första
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Koden för den andra knappen fungerar också som för den första
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 18: 7-stiftspiano: Lösning 2

![Lösning 2](18_7_pin_piano_2.png)

```c++
const int speaker_pin = 8;
const int pin_1 = 2;
const int pin_2 = 3;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(pin_1, INPUT);
  pinMode(pin_2, INPUT);
}

void loop()
{
  if (digitalRead(pin_1) == HIGH)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
  if (digitalRead(pin_2) == HIGH)
  {
    tone(speaker_pin, 196, 250);
    delay(196);
  }
}
```

\pagebreak

## Lektion 18: 7-stiftspiano: Uppgift 3

Bygg en tredje tangent på stift 4.
Den behöver också ett eget motstånd.
Tangenten ska ha en tonhöjd på 220 Hertz.

![En riktig Groninger kan redan spela vilt!](18_kim_feenstra_vader_ja.png)

> En riktig Groninger kan redan spela vilt!

\pagebreak

## Lektion 18: 7-stiftspiano: Lösning 3

![Lösning 3](18_7_pin_piano_3.png)

```c++
const int speaker_pin = 8;
const int pin_1 = 2;
const int pin_2 = 3;
const int pin_3 = 4;

void setup()
{
  pinMode(speaker_pin, OUTPUT);
  pinMode(pin_1, INPUT);
  pinMode(pin_2, INPUT);
  pinMode(pin_3, INPUT);
}

void loop()
{
  if (digitalRead(pin_1) == HIGH)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
  if (digitalRead(pin_2) == HIGH)
  {
    tone(speaker_pin, 196, 250);
    delay(196);
  }
  if (digitalRead(pin_3) == HIGH)
  {
    tone(speaker_pin, 220, 250);
    delay(196);
  }
}
```

\pagebreak

## Lektion 18: 7-stiftspiano: Slutuppgift

Bygg ett piano med sju tangenter. Se figuren 'Frekvenser' för resten av tonerna.

![Frekvenser](18_frequenties.png)

> Frekvenser

![Pianister blir vilda av ditt piano!](18_jan_vayne.jpeg)

> Pianister blir vilda av ditt piano!
