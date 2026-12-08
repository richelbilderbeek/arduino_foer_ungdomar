# 8. LDR

Under den här lektionen använder vi ett ljusberoende motstånd, som kallas LDR.

## 8.1 Uppgift

Bygg upp:

- en potentiometer, på A0

Programmera:

- en `const`-variabel `potmeter_stift` med rätt stift
- att läsa av värdet från potentiometern med `analogRead`
- att skriva ut värdet från potentiometern till Serial Monitor
- att vänta 100 millisekunder varje `loop`

\pagebreak

## 8.2 Lösning

![Bild](08_potmeter.png)

```
const int potmeter_stift = A0;

void setup()
{
  pinMode(potmeter_stift, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.print(analogRead(potmeter_stift));
  delay(100);
}
```

\pagebreak

## 8.3 Uppgift

Skriv om programmet lite så att det har en funktion som heter `visar_potmeter`.

`visar_potmeter` gör redan följande:

- läser av värdet från potentiometern med `analogRead`
- skriver ut värdet från potentiometern till Serial Monitor

Lägg till följande i `visar_potmeter`:

```
if (analogRead(potmeter_stift) < 512)
{
  Serial.print("Potmeter ar till vanster");
}
else
{
  Serial.print("Potmeter ar till hoger");
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`<`|'mindre än'

![Smiley med fluga](EmojiBowtie.png) | `512` ligger precis i mitten av alla möjliga värden som `analogRead` kan ge
:-------------:|:----------------------------------------:

\pagebreak

## 8.4 Lösning

```
const int potmeter_stift = A0;

void setup()
{
  pinMode(potmeter_stift, INPUT);
  Serial.begin(9600);
}

void loop()
{
  visar_potmeter();
  delay(100);
}

void visar_potmeter()
{
  Serial.print(analogRead(potmeter_stift));
  if (analogRead(potmeter_stift) < 512)
  {
    Serial.print("Potmeter ar till vanster");
  }
  else
  {
    Serial.print("Potmeter ar till hoger");
  }
}
```

\pagebreak

## 8.5 Uppgift

Byt ut potentiometern mot en LDR.
En LDR ansluts ungefär som en knapp:

- det första benet går till 5V
- det andra benet går till ett motstånd på 10 kOhm, som går till GND
- det andra benet går också till A0

Kör programmet med samma kod.

Vilka värden ger LDR:en om du skymmer ljuset med handen?
Vilka värden ger LDR:en om den får fullt ljus?

\pagebreak

## 8.6 Lösning

![Bild](08_ldr.png)

\pagebreak

## 8.7 Slutuppgift

Lägg till en LED på stift 13.

Om du håller handen över LDR:en:

- ska LED:en tändas
- ska Serial Monitor skriva 'Det ar morkt'

Om du inte håller handen över LDR:en:

- ska LED:en vara släckt
- ska Serial Monitor skriva 'Det ar ljust'

