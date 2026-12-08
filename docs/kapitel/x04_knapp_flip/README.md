# Lektion 4: Knappflipp

I den här lektionen kommer vi att lära oss hur man använder en variabel.

![Smiley med fluga](EmojiBowtie.png) | Lektionen kallas 'knappflipp' eftersom du programmerar med en så kallad flip-flop
:-------------:|:----------------------------------------:

\pagebreak

## 4.1. Knappflipp: Intro

Vi börjar med denna krets:

![Flödesschema](04_knop_flip.png)

![Smiley med solglasögon](EmojiSunglasses.png) | Hej, jag känner igen den här kretsen!
:-------------:|:----------------------------------------:

\pagebreak

Och vi använder den här koden:

```c++
const int led_stift = 13;
const int knapp_stift = 2;

void setup()
{
  pinMode(led_stift, OUTPUT);
  pinMode(knapp_stift, INPUT);
}

void loop()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    digitalWrite(led_stift, HIGH);
  }
  else
  {
    digitalWrite(led_stift, LOW);
  }
}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Hej, jag känner igen den här koden!
:-------------:|:----------------------------------------:

\pagebreak

## 4.2. Knappflipp: Uppgift 1, tänd lampan

Överst i koden, ovanför `setup`, lägg till:

```c++
boolean ar_pa = false;
```

Använd en `if`-sats i början av `loop` för att se om knappen är
nedtryckt. Om så är fallet, sätt `ar_pa` till `true`:

```c++
if (/* knappen är nedtryckt */)
{
  ar_pa = true;
}
```

Använd efter den första `if`-satsen i `loop` en andra `if`-sats för att se om `ar_pa`
är lika med `true`. Om ja, slå på LED:en. Om inte, stäng av LED:en.

```c++
if (ar_pa == true)
{
  // slå på LED:en
}
else
{
  // stäng av LED:en
}
```

Vad ser du?

\pagebreak

## 4.3. Knappflipp: Lösning


```c++
// ...
boolean ar_pa = false;

// ...

void loop()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    ar_pa = true;
  }

  if (ar_pa == true)
  {
    digitalWrite(led_stift, HIGH);
  }
  else
  {
    digitalWrite(led_stift, LOW);
  }
}
```

När du trycker på knappen lyser LED:en för alltid.

\pagebreak

## 4.4. Knappflipp: Uppgift 2, låt lampan vara fortsatt tänd eller släckt

Vi ska nu programmera att:

- När du trycker på knappen tänds LED:en och förblir tänd
- När du sedan trycker på knappen igen kommer LED:en att släckas och förbli släckt
- När du sedan trycker på knappen igen kommer LED:en att tändas och förbli tänd
- Och så vidare

Justera den `if`-sats som kontrollerar om knappen trycks ned:

```c++
if (digitalRead(knapp_stift) == HIGH)
{
  if (ar_pa == true)
  {
    ar_pa = false;
  }
  else
  {
    ar_pa = true;
  }
}
```

Ladda upp koden. Vad ser du? Om du ser något konstigt så stämmer det!

![Smiley med fluga](EmojiBowtie.png) | Vad ser du?|![Smiley med solglasögon](EmojiSunglasses.png) | Om du ser något konstigt så stämmer det!
:-------------:|:----------------:|:-------------:|:----------------------------------------:

\pagebreak

## 4.5. Knappflipp: Lösning 2

```c++
// ...

void loop()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    if (ar_pa == true)
    {
      ar_pa = false;
    }
    else
    {
      ar_pa = true;
    }
  }

  // ...

}
```

![Smiley med fluga](EmojiBowtie.png) | När du trycker på knappen lyser LED:en svagt. När du släpper knappen kommer LED:en antingen att vara tänd eller släckt för alltid
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Det beror på att Arduinon snabbt och ofta tänder och släcker ljuset
:-------------:|:----------------------------------------:

\pagebreak

## 4.6. Knappflipp: Finjustering av knappfunktionen, uppgift 2

Låt oss finjustera knappen:
När knappen trycks ned, låt Arduinon vänta 200 millisekunder innan den kör igång loopen igen.

\pagebreak

## 4.7. Knappflipp: Finjustering av knappfunktionen, lösning

När knappen trycks ned, lägg till en rad `delay(200);` inuti `if`-satsen.
Det kan göras före eller efter `if`-satserna med `ar_pa`.

```c++
// ...

void loop()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    // ... [if (ar_pa == true) ...]

    delay(200);

    // ... [if (ar_pa == true) ...]
  }

  // ...

}
```

\pagebreak

## 4.8. Knappflipp: Uppgift 3, styr två LED:er

Vi ska ansluta en andra LED. Du kan byta mellan LED:erna genom att trycka på knappen.

- Anslut en andra grön LED till stift 12
- Ändra längst upp i koden:

```c++
// led_stift är bortkopplat
const int led_stift_rod = /* stift numret */;
const int led_stift_gron = /* stift numret */;
// ... [knapp_stift ändras inte]
// ar_pa är bortkopplat
int vilken_led_pa = 1;
```

- Se till att de två LED:erna och knappen ställs in i koden, i `setup`.
- Ändra hur knappen fungerar i `loop` i koden:

```c++
if (/* knappen är nedtryckt */)
{
  vilken_led_pa = vilken_led_pa + 1;
  if (vilken_led_pa == 3)
  {
    vilken_led_pa = 1;
  }

  // ... [vänta 200 millisekunder]
}
```

- Låt koden i `loop` nu reagera på 'vilken_led_pa':

```c++
if (vilken_led_pa == 1)
{
  // Tänder röda LED:en, släcker gröna LED:en
}
if (vilken_led_pa == 2)
{
  // Släcker röda LED:en, tänder gröna LED:en,
}
```

\pagebreak

## 4.9. Knappflipp: Styr två LED:er, lösning

![4.9 Knappflipp: styr två LED:er, lösning](04_knapp_flip_2_zoom.png)

\pagebreak

```c++
const int led_stift_rod = 13;
const int led_stift_gron = 12;
const int knapp_stift = 2;
int vilken_led_pa = 1;

void setup()
{
  pinMode(led_stift_rod, OUTPUT);
  pinMode(led_stift_gron, OUTPUT);
  pinMode(knapp_stift, INPUT);
}

void loop()
{
  if (/* knappen är nedtryckt */)
  {
    vilken_led_pa = vilken_led_pa + 1;
    if (vilken_led_pa == 3)
    {
      vilken_led_pa = 1;
    }

    // ... [vänta 200 millisecond]
  }

  if (vilken_led_pa == 1)
  {
    digitalWrite(led_stift_rod, HIGH);
    digitalWrite(led_stift_gron, LOW);
  }
  if (vilken_led_pa == 2)
  {
    digitalWrite(led_stift_rod, LOW);
    digitalWrite(led_stift_gron, HIGH);
  }
}
```

## 4.10. Knappflipp: Slutuppgift

Vi ska ansluta en tredje LED. Genom att trycka på knappen kan du byta
från den första till den andra och till den tredje LED:en.

