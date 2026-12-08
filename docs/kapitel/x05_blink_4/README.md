# Lektion 5: Blink 4

I den här lektionen använder vi 4 lysdioder och funktioner.

## 5.1 Uppgift

- Gör en koppling med 2 LED:er, där varje LED har ett eget motstånd på 1000 Ohm
- Anslut den första LED:en till stift 2
- Anslut den andra LED:en till stift 3
- Ladda upp den här koden:

```c++
const int stift_led_1 = 2;
const int stift_led_2 = 3;
const int vantetid = 1000;

void setup()
{
  pinMode(stift_led_1, OUTPUT);
  pinMode(stift_led_2, OUTPUT);
}

void loop()
{
  digitalWrite(stift_led_1, HIGH);
  digitalWrite(stift_led_2, LOW);
  delay(vantetid);
  digitalWrite(stift_led_1, LOW);
  digitalWrite(stift_led_2, HIGH);
  delay(vantetid);
}
```

\pagebreak

## 5.2 Lösning

![5.2 Lösning](5_2.png)

\pagebreak

## 5.3 `vanta_lite`, uppgift

Vi skriver vår första funktion!

- Lägg till den här koden ovanför `loop`:

```c++
void vanta_lite()
{
  delay(vantetid);
}
```

- Ersätt de två `delay(vantetid);` i `loop` med `vanta_lite();`

\pagebreak

## 5.4 `vanta_lite`, lösning

```c++
// ...

void setup()
{
  // ...
}

void vanta_lite()
{
  delay(vantetid);
}

void loop()
{
  // ... [ljuser bara LED 1]
  vanta_lite();
  // ... [ljuser bara LED 1]
  vanta_lite();
}
```

\pagebreak

## 5.5 `ljuser_bara_led_1`, uppgift

- Skriv en funktion, `ljuser_bara_led_1`,
   som ser till att bara LED 1 lyser (med andra ord:
   LED 2 måste vara släckt)
- Använd `ljuser_bara_led_1` i `loop`

\pagebreak

## 5.6 `ljuser_bara_led_1`, lösning

```c++
void ljuser_bara_led_1()
{
  digitalWrite(stift_led_1, HIGH);
  digitalWrite(stift_led_2, LOW);
}

void loop()
{
  ljuser_bara_led_1();
  // ...
}
```

## 5.7 `ljuser_bara_led_2`, uppgift

- Skriv en funktion, `ljuser_bara_led_2`,
   som ser till att bara LED 2 lyser (med andra ord:
   LED 1 måste vara släckt)
- Använd `ljuser_bara_led_2` i `loop`

\pagebreak

## 5.8 `ljuser_bara_led_2`, lösning

```c++
void ljuser_bara_led_2()
{
  digitalWrite(stift_led_1, LOW);
  digitalWrite(stift_led_2, HIGH);
}

void loop()
{
  // ...
  ljuser_bara_led_2();
}
```

## 5.9 `ljuser_bara_led_3`, uppgift

- Bygg in en tredje LED på stift 4
- Skapa en ny variabel `stift_led_3` för den här LED:en
- Skriv en funktion, `ljuser_bara_led_3`,
   som ser till att bara LED 3 lyser (med andra ord:
   lysdiod 1 och 2 måste vara släckta)
- Använd `ljuser_bara_led_3` i `loop`
- Låt i `loop` först bara LED 1 lysa, vänta lite,
   låt bara LED 2 lysa, vänta lite,
   låt bara LED 3 lysa, vänta lite

\pagebreak

## 5.10 `ljuser_bara_led_3`, lösning

```c++
// ...
const int stift_led_3 = 4;

void setup()
{
  // ...
  pinMode(stift_led_3, OUTPUT);
}

void ljuser_bara_led_1()
{
  // ...
  digitalWrite(stift_led_3, LOW);
}

void ljuser_bara_led_2()
{
  // ...
  digitalWrite(stift_led_3, LOW);
}

void ljuser_bara_led_3()
{
  digitalWrite(stift_led_1, LOW);
  digitalWrite(stift_led_2, LOW);
  digitalWrite(stift_led_3, HIGH);
}

void loop()
{
  // ...
  ljuser_bara_led_3();
  vanta_lite();
}
```

\pagebreak


## 5.11 Slutuppgift

- Anslut en fjärde LED, till stift 5
- Skapa en ny variabel `stift_led_4` för den här LED:en
- Skriv en funktion, `ljuser_bara_led_4`,
   som ser till att bara LED 4 lyser (med andra ord:
   lysdiod 1, 2 och 3 måste vara släckta)
- Använd `ljuser_bara_led_4` i `loop`
- Gör ett Knight Rider-mönster i `loop`:
   lamporna ska tändas i ordningen 1-2-3-4-3-2.
   Det måste alltid finnas exakt en lampa som lyser.

