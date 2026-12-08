# 14. Servomotor med potentiometer

## 14.1 Uppgift

Anslut en potentiometer.
Mittstiftet ska gå till `A0`.
Se figuren 'Servomotor och potentiometer'.

![Servomotor och potentiometer](3_servo_motor_met_potmeter.png)

\pagebreak

Använd den här koden:

```c++
#include <Servo.h>

Servo min_servo;

void setup()
{
  Serial.begin(9600);
  min_servo.attach(9);
  pinMode(A0, INPUT);
}

void loop()
{
  min_servo.write(
    map(analogRead(A0),0,1024,45,135)
  );
  delay(100);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:--------------------------------:|:----------------------------------------:
`map(analogRead(A0),0,1024,45,135)` |'Kära dator, läs av spänningen på `A0`. Det är ett värde från 0 till 1024. Omvandla det avlästa värdet till ett värde mellan 45 och 135.'


## 14.2 Slutuppgift

Styr en servomotor perfekt med en potentiometer.
Använd det lägsta och högsta värdet som du har hittat med din servomotor.

