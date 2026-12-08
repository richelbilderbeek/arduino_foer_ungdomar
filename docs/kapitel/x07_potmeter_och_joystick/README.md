# Lektion 7: Potentiometer och joystick

I den här lektionen ska vi använda en potentiometer,
en joystick och en funktion som returnerar ett värde.

## 7.1 Potentiometer: anslut, uppgift

Anslut en potentiometer. Gör följande anslutningar:

Potentiometer | Arduino
--------------|--------
Vänster ben   | 5V
Mellanben     | A0
Höger ben     | GND

\pagebreak

## 7.2 Potentiometer: anslut, lösning

![Bild](7_potmeter.png)

\pagebreak

## 7.3 Potentiometer: start, uppgift

- Starta den seriella monitorn med 9600 baud i `setup`
- Skapa en variabel `vantetid` med värdet 100
- Skapa en funktion `vanta_lite` som väntar `vantetid`
   millisekunder
- Skapa en funktion `visar_potmeter`, som skickar ordet `potentiometer` till
   den seriella monitorn
- Använd `visar_potmeter` och `vanta_lite` i `loop`

\pagebreak

## 7.4 Potentiometer: start, lösning

```c++
const int vantatid = 100; //milliseconden

void setup()
{
  Serial.begin(9600);
}

void visar_potmeter()
{
  Serial.print("potmeter");
}

void vanta_lite()
{
  delay(vantatid);
}

void loop()
{
  visar_potmeter();
  vanta_lite();
}
```

\pagebreak

## 7.5 Potentiometer: läs, uppgift

- Skapa en variabel `potmeter_stift` med värdet `A0`.
- Ställ i `setup` in `pinMode` för `potmeter_stift` till `INPUT`.
- Lägg till den här funktionen:

```
int lasa_potmeter()
{
  return analogRead(potmeter_stift);
}
```

- Ersätt texten `"potentiometer"` i `visar_potmeter` med `lasa_potmeter()`
- Ladda upp programmet och vrid på potentiometern. Vilka tal kommer ut?

\pagebreak

## 7.6 Potentiometer: läs, lösning

```
const int potmeter_stift = A0;
//...

void setup()
{
  // ...
  pinMode(potmeter_stift, INPUT);
}

int lasa_potmeter()
{
  return analogRead(potmeter_stift);
}

void visar_potmeter()
{
  Serial.print(lasa_potmeter());
}
```

Talen som kommer från `lasa_potmeter` ligger mellan noll och 1023.

\pagebreak

## 7.7 Potentiometer: styrning, uppgift

- Anslut en LED till stift 11
- Skapa en variabel `led_stift` med rätt värde
- Ställ i `setup` in `pinMode` för `led_stift` till `OUTPUT`.
- Lägg till den här raden i `visar_potmeter`:

```c++
analogWrite(led_stift, lasa_potmeter());
```

- Ladda upp och vrid på potentiometern. Vad ser du?

\pagebreak

## 7.8 Potentiometer: styrning, lösning

```c++
// ...
const int led_stift = 11;

void setup()
{
  // ...
  pinMode(led_stift, OUTPUT);
}

void visar_potmeter()
{
  // ...
  analogWrite(led_stift, lasa_potmeter());
}
```

Om du vrider på potentiometern ser du att LED:en går från av till på
fyra gånger.

\pagebreak

## 7.9 Potentiometer: bra styrning, uppgift

- Ändra följande kod ...

```c++
analogWrite(led_stift, lasa_potmeter());
```

... till den här:

```c++
analogWrite(led_stift, lasa_potmeter() / 4);
```

- Vad ser du?
- Vad tror du att `/` betyder? Tips: var ser du sådana här snedstreck
   i matte?

\pagebreak

## 7.10 Potentiometer: bra styrning, lösning

- Du ser att LED:en nu går från av till tänd en gång när du vrider
   på potentiometern
- `/` betyder 'delat med'. Det är samma bråkstreck som i
   bråk och procent!

\pagebreak

## 7.11 Potentiometer: anslut joystick, uppgift

- Byt ut potentiometern mot en joystick. Gör följande anslutningar:

Joystick | Arduino
---------|--------
VCC      | 5V
V        | A0
H        | A1
GND      | GND

- Om du har kopplat rätt kan du nu styra LED:en med joysticken

\pagebreak

## 7.12 Potentiometer: anslut joystick, lösning

![Bild](7_joystick.png)

\pagebreak

## 7.13 Potentiometer: läs joystick, uppgift

Ersätt texten `potentiometer` i koden med `joystick_vertical`.
Använd 'Find' (CTRL-F eller 'Edit | Find') för det, och
använd 'Replace All' ('Ersätt alla').

![Sök, klicka här på 'Ersätt alla'](7_edit_find.png)

\pagebreak

## 7.14 Potentiometer: läs joystick, lösning

```c++
const int vertikal_joystick_stift = A0;
// ...

void setup()
{
  pinMode(vertikal_joystick_stift, INPUT);
  // ...
}

int lasa_joystick_vertikalt()
{
  return analogRead(vertikal_joystick_stift);
}

void visar_joystick_vertikalt()
{
  Serial.print(lasa_joystick_vertikalt());
  analogWrite(led_stift, lasa_joystick_vertikalt() / 4);
}

void loop()
{
  visar_joystick_vertikalt();
  // ...
}
```

\pagebreak

## 7.15 Potentiometer: Slutuppgift

- Anslut en andra LED
- Den andra LED:en ska reagera som den första LED:en, men när
   joysticken flyttas horisontellt

