# Lektion 20: Piano med 1 stift och 7 motstånd i serie

I den här lektionen ska vi bygga ett piano som bara behöver ett stift och 8 motstånd.

![Med den här bråkserien kan du beräkna pi](20_leibniz.png)

![Smiley med solglasögon](EmojiSunglasses.png) | pi är ett känt tal mellan tre och fyra
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Det har inget med piano att göra...
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 1

Bygg 'Uppgift 1':

![Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 1](20_1.png)

Ladda upp den här koden till din Arduino:

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  Serial.begin(9600);
  pinMode(A0, INPUT);
}

void loop()
{
  const int piano_waarde = analogRead(piano_pin);
  Serial.println(piano_waarde);
  delay(100);
}

```

- Vilket värde får Arduinon när man trycker på knappen?
- Vilket värde får Arduinon när knappen inte är nedtryckt?

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Lösning 1

När du trycker på knappen får du värdet 0.
När knappen inte är nedtryckt får du värdet 1023.

![Bild](20_1_aan.png)

> När knappen trycks in

![Bild](20_1_uit.png)

> När knappen inte är nedtryckt

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 2

När knappen trycks ned ska piezon pipa i 250 millisekunder med en frekvens på 175 Hertz.
Låt Arduinon vänta i 1 millisekund i slutet av `loop`.

![Smiley med fluga](EmojiBowtie.png) | Om du inte kommer ihåg hur man gör, kolla föregående lektion!
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Lösning 2

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  Serial.begin(9600);
  pinMode(A0, INPUT);
}

void loop()
{
  const int piano_waarde = analogRead(piano_pin);
  Serial.println(piano_waarde);
  if (piano_waarde < 150)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
  delay(1);
}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Åh ja, det var så man gjorde!
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 3

Bygg följande:

![Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 3](20_2.png)

Programmera den andra knappen så att den ger en ton på 196 Hertz.

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Lösning 3

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  Serial.begin(9600);
  pinMode(A0, INPUT);
}

void loop()
{
  const int piano_waarde = analogRead(piano_pin);
  Serial.println(piano_waarde);
  if (piano_waarde < 150)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
  else if (piano_waarde < 300)
  {
    tone(speaker_pin, 196, 250);
    delay(250);
  }
  delay(1);
}
```

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 4

Bygg följande:

![Uppgift 4](20_3.png)

> Uppgift 4

Programmera den tredje knappen så att den ger en ton på 220 Hertz.

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Lösning 4

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  Serial.begin(9600);
  pinMode(A0, INPUT);
}

void loop()
{
  const int piano_waarde = analogRead(piano_pin);
  Serial.println(piano_waarde);
  if (piano_waarde < 150)
  {
    tone(speaker_pin, 175, 250);
    delay(250);
  }
  else if (piano_waarde < 300)
  {
    tone(speaker_pin, 196, 250);
    delay(250);
  }
  else if (piano_waarde < 450)
  {
    tone(speaker_pin, 220, 250);
    delay(250);
  }
  delay(1);
}
```

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 5

Bygg nu en fjärde knapp själv.

Programmera den fjärde knappen så att den ger en ton på 247 Hertz.

![En NES-kontroller har också 4 knappar](20_nes_controller.jpeg)

> En NES-kontroller har också 4 knappar

\pagebreak

## Lektion 20: Piano med 1 stift och 7 motstånd i serie: Lösning 5

![Lektion 20: Piano med 1 stift och 7 motstånd i serie: Uppgift 5](20_4.png)

```c++
const int speaker_pin = 8;
const int piano_pin = A0;

void setup()
{
  Serial.begin(9600);
  pinMode(A0, INPUT);
}

void loop()
{
  // ... vorige code hier
  else if (piano_waarde < 600)
  {
    tone(speaker_pin, 247, 250);
    delay(250);
  }
  delay(1);
}
```

\pagebreak

## Slutuppgift

Gör klart pianot med sju knappar.
De sista tonerna är 262, 294 och 330 Hertz.

![Bild](20_amina_figarova.jpeg)

> Amina Figarova behöver verkligen använda fler än sju fingrar
