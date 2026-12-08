# 15. FSR med servo

I den här lektionen ska vi styra en servo med en FSR.

## 15.1 Anslut en FSR utan servo

Först ansluter vi bara en FSR:

![FSR](4_FSR_met_servo_zonder_servo.png)

> FSR

![Smiley med fluga](EmojiBowtie.png) | Finns det ingen FSR? Använd då en LDR
:-------------:|:----------------------------------------:

\pagebreak

## 15.2 Kod: läs av FSR:en med den seriella monitorn

Med den här koden mäter vi FSR:ens värde:

```c++
void setup()
{
  pinMode(A0, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A0));
  delay(100);
}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Har du glömt vad det här gör? Se lektion `9. LDR`
:-------------:|:----------------------------------------:

## 15.3 Uppgifter 1

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Tryck på FSR:en med fingrarna (eller, med en LDR: håll fingret över LDR:en)
      medan du tittar på den seriella monitorn. Vad ser du?
 3. Ändra `Serial.println` till `Serial.print`. Vad ser du?
 4. Ändra texten `Serial.begin(9600)` till `Serial.begin(4800)`. Vad ser du? Varför?
 5. Ta bort sladden till `A0`. Ja, ta bort sladden mellan `A0` och LDR:en.
      Titta på den seriella monitorn. Vad ser du?

\pagebreak

## 15.4 Lösningar 1

 1. Du ser ett tal från noll till 1023, beroende på FSR:ens värde
 2. Talen ändras
 3. Alla tal kommer efter varandra på samma rad
 4. Nu visar den seriella monitorn oläsbar text. Det beror på att Arduinon skickar texten långsammare
      till din dator (4800) än din dator läser texten (9600)
 5. Nu ser du att talet ändras slumpmässigt. Det kallas en flytande ingång

## 15.5 Anslut en FSR med servo

Nu kopplar vi även in en servo. Om du vill fuska: se figuren 'Anslut FSR med servo'.

![Anslut FSR med servo](4_FSR_met_servo.png)

> Anslut FSR med servo

\pagebreak

### 15.6 Reagera på FSR:en

Nu ska vi få servon att reagera på FSR:en:

Använd den här koden:

```c++
#include <Servo.h>

Servo mijn_servo;

void setup()
{
  Serial.begin(9600);
  mijn_servo.attach(9);
  pinMode(A0, INPUT);
}

void loop()
{
  mijn_servo.write(
    map(analogRead(A0),0,1024,45,135)
  );
  delay(100);
}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Har du glömt vad det här gör? Se lektion `4. Fler servomotorer`
:-------------:|:----------------------------------------:

### 15.7 Slutuppgift

Se till att servon reagerar perfekt på FSR:en.
Du måste själv ta reda på det lägsta och högsta värdet.
