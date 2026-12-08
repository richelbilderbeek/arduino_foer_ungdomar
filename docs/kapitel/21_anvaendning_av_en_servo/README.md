# Lektion 21: Användning av en servo

En servo är en motor som man kan ställa i en viss vinkel.

![Smiley med solglasögon](EmojiSunglasses.png) | Servon används ofta i robotar
:-------------:|:----------------------------------------:

## 21.1 Anslutning

Bilden visar hur man ansluter en servo:

![Anslut en servomotor](anvaending_av_en_servo_servo_motor_1.png)

![Smiley med solglasögon](EmojiSunglasses.png) | De flesta servon kan inte rotera ett helt varv
:-------------:|:----------------------------------------:

\pagebreak

## 21.2 Kod

Använd den här koden:

```c++
#include <Servo.h>

Servo min_servo;

void setup()
{
  Serial.begin(9600);
  min_servo.attach(9);
}

void loop()
{
  if (Serial.available())
  {
    const int vard = Serial.parseInt();
    Serial.print("Jag satter servon pa ");
    Serial.println(vard);
    min_servo.write(vard);
    delay(1000);
  }
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`Servo min_servo;` |'Kära dator, kom ihåg en Servo som heter `min_servo`'.
`min_servo.attach(9);` |'Kära dator, `min_servo` sitter på stift 9'.
`if (Serial.available()) {}` |'Kära dator, har något skrivits in i den seriella monitorn? Gör i så fall det som står inom måsvingarna'.
`Serial.parseInt()` |'Kära dator, läs talet (inte ordet) som skrevs in'.
`const int vard` |'Kära dator, kom ihåg ett heltal som heter `vard`, som bara får läsas'.
`min_servo.write(vard);` |'Kära dator, ställ servon i en vinkel på `vard` grader'.

\pagebreak

## 21.3. Skicka värden till Arduinon

När du har laddat upp koden till Arduinon kan du använda `Serial Monitor`
för att skicka tal till Arduinon. Du kan se det på bilden:

![Skicka tal till Arduinon](anvaending_av_en_servo_servo_motor_serial.png)

![Smiley med solglasögon](EmojiSunglasses.png) | Så här kan du prata med Arduinon
:-------------:|:----------------------------------------:

## 21.4. Uppgift 1

  1. Ta reda på det lägsta och högsta talet för en servomotor.
  2. Beräkna skillnaden mellan det lägsta och det högsta talet.

\pagebreak

### 21.4. Svar

  1. Ha, det kan du ta reda på själv :-)
  2. Den ligger någonstans mellan 80 och 150 grader, beroende på din servomotor

## 21.5. Slutuppgift

Styr en servomotor perfekt med den seriella monitorn.
Använd det lägsta och högsta värdet som du har hittat med din servomotor.
