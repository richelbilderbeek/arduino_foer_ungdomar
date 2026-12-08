# Lektion 3: Knapp if ... else

I den här lektionen låter vi Arduino ställa frågor till sig själv.

![Smiley med solglasögon](EmojiSunglasses.png) | Så Arduino blir en sorts filosof!
:-------------:|:----------------------------------------:


## 3.1. Knapp if ... else: Anslut

![Strömkretsen](3_knop_if_else.png)

![Smiley med solglasögon](EmojiSunglasses.png) | Motståndet till jord kallas ett 'Pull Down'-motstånd
:-------------:|:----------------------------------------:

\pagebreak

## 3.2. Knapp if ... else: Kod

Här är koden för att få LED:en att tändas,
när knappen trycks in:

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
  digitalWrite(led_stift, digitalRead(knapp_stift));
}
```

![Dator](EmojiComputer.png)|`digitalRead(knapp_stift)`
:-----------:|:----------------------------------------:
![Smiley](EmojiSmiley.png) |'Ge mig `HIGH` om `knapp_stift` har spänning. Ge mig annars `LOW`'

![Dator](EmojiComputer.png)|`digitalWrite(led_stift, digitalRead(knapp_stift))`
:-----------:|:----------------------------------------:
![Smiley](EmojiSmiley.png) |'Ge spänning till `led_stift` om `knapp_stift` har spänning'

\pagebreak

## 3.3. Knapp if ... else: Fråga

När du trycker på knappen, släcks eller tänds LED:en?

![Smiley med fluga](EmojiBowtie.png) | 'Pull Down'-motståndet ser till att stift 2 är anslutet till GND när knappen inte trycks in
:-------------:|:----------------------------------------:

## 3.4. Knapp if ... else: Svar

LED:en tänds när du trycker på knappen.

![Smiley med solglasögon](EmojiSunglasses.png) | LED:en tänds när du trycker på knappen
:-------------:|:----------------------------------------:

\pagebreak

## 3.5. Knapp if ... else: `if`

Med en `if`-sats kan du få Arduinon att göra något om ett villkor är uppfyllt,
t.ex. så här:

```c++
if (digitalRead(knapp_stift) == HIGH)
{
  digitalWrite(led_stift, HIGH);
}
else
{
  digitalWrite(led_stift, LOW);
}
```

Den här koden kontrollerar om det finns spänning på `knapp_stift`.
Om ja, ger Arduinon spänning på `led_stift`.
Annars (`else`) stänger Arduinon av spänningen på `led_stift`.

![Dator](EmojiComputer.png) |`if (digitalRead(knapp_stift) == HIGH) {}`
:------------:|:------------------------------------------:
 ![Smiley](EmojiSmiley.png) |'Kära dator, om det finns spänning på `knapp_stift`, gör det som står inom måsvingarna'


![Smiley med solglasögon](EmojiSunglasses.png) | `=` kan tolkas som "blir". "==" kan tolkas som "är det lika med?"
:-------------:|:----------------------------------------:

\pagebreak

## 3.6. Knapp if ... else: Uppgift 1

Det här är exempelkoden, som inte är helt färdig:

```c++
void setup()
{
  pinMode(4, INPUT );
  pinMode(5, OUTPUT);
  pinMode(6, OUTPUT);
}

void loop()
{

  if (digitalRead(4) == HIGH)
  {
    digitalWrite(5, HIGH);
  }
  else
  {
    digitalWrite(6, LOW);
  }
}
```

Ändra koden så att:

- när du trycker på knappen tänds lampan
- om du inte trycker på knappen förblir lampan släckt
- använd variabler för att namnge stiften

![Smiley med fluga](EmojiBowtie.png) | Det används inget semikolon efter de runda parenteserna för `if`.
:-------------:|:----------------------------------------:

\pagebreak

## 3.7. Knapp if ... else: Lösning 1

```c++
// ...

void setup()
{
  // ...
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

![Smiley med solglasögon](EmojiSunglasses.png)| `// ...` betyder 'koden du redan har där'
:-------------:|:----------------------------------------:

\pagebreak

## 3.8. Knapp if ... else: Uppgift 2

Anslut en andra grön LED. Ändra koden så att:

- när du trycker på knappen tänds den första LED:en och den andra LED:en släcks
- när du inte trycker på knappen är den första LED:en släckt och den andra LED:en tänd
- namnge variabeln för stiftet på den röda LED:en `led_stift_rod` och för den
   gröna LED:en `led_stift_gron`

![Smiley med solglasögon](EmojiSunglasses.png)| Du kan skriva flera rader inom måsvingarna i en `if`-sats. Precis som mellan måsvingarna i `setup` och `loop`!
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | Glöm inte `else` ('annars')!
:-------------:|:----------------------------------------:

\pagebreak

## 3.9. Knapp if ... else: Lösning 2

Bilden `Lösning för 'Knapp med två LED:er'` visar hur man ansluter det.

![Lösning för 'Knapp med två LED:er'](3_knop_if_else_2.png)

\pagebreak

Det här är koden:

```c++
const int led_stift_rod = 13;
const int led_stift_gron = 12;
// ...


void setup()
{
  pinMode(led_stift_rod, OUTPUT);
  pinMode(led_stift_gron, OUTPUT);
  // ...
}

void loop()
{
  if (/* ... */)
  {
    digitalWrite(led_stift_gron, LOW);
    digitalWrite(led_stift_rod, HIGH);
  }
  else
  {
    digitalWrite(led_stift_gron, HIGH);
    digitalWrite(led_stift_rod, LOW);
  }
  delay(10);
}
```

![Smiley med fluga](EmojiBowtie.png)| `/* ... */` betyder också 'koden du redan har där'
:-------------:|:----------------------------------------:

\pagebreak

## 3.10. Knapp if ... else: Slutuppgift

![Slutuppgift](3_knop_if_else_slutuppgift.png)

Anslut en andra knapp. Ändra koden så att

- om du trycker på den första knappen tänds den första LED:en
- om du släpper den första knappen ska den första LED:en slockna
- om du trycker på den andra knappen slocknar den andra LED:en
- om du inte trycker på den andra knappen tänds den andra LED:en

![Smiley med solglasögon](EmojiSunglasses.png)| Du kan använda mer än en `if`-sats
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | För en andra knapp behöver du ett andra motstånd på tiotusen ohm
:-------------:|:----------------------------------------:

