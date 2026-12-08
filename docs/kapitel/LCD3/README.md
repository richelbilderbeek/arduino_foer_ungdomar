# LCD-lektion 3

Du kan göra många saker med LCD-skärmar. I den här lektionen ska vi programmera.

![ArduinoInvaders är ett spel som fungerar med en LCD](ArduinoInvaders.jpg)

## Program 1: Programmera en smiley

```
#include <LiquidCrystal.h>

LiquidCrystal lcd(12, 11, 5, 4, 3, 2);

byte smiley[8] = {
  0b00000,
  0b00000,
  0b01010,
  0b00000,
  0b00000,
  0b10001,
  0b01110,
  0b00000
};

int kolumn = 0;
int rad = 0;

void setup() {
  lcd.begin(16, 2);
  lcd.createChar(1, smiley);
}

void loop() {
  lcd.setCursor(rad, kolumn);
  lcd.write(1);
  delay(1000);
}
```

### Uppdrag

- Anslut en LCD-skärm, som i föregående lektion
- Skriv in koden ovan.
- Vad ser du?
- Vad betyder `#include <LiquidCrystal.h>`? Tips: ta bort den raden
- Vad betyder 'byte'? Tips: vad är en bit? Vad kallas åtta bitar?
- I `byte smiley[8]`, vad betyder `[8]`? Tips: hur många rader kommer efter?
- I `byte smiley[8]`, vad betyder `smiley`? Tips: kan du ändra det till `docka`?
- Vad betyder `0b` i `0b00000`? Tips: efter 'b', vilka siffror ser du och vilka ser du inte?
- Vad betyder raderna med `0b01010`? Tips: ändra några nollor till ettor och tvärtom
- Vad betyder `LiquidCrystal lcd(12, 11, 5, 4, 3, 2)`? Tips: vilka stift går sladdarna till?
- Vad betyder `lcd.begin(16, 2)`? Tips: hur många tecken kan visas på din LCD-skärm?
- Vad betyder `lcd.createChar(1, smiley)`? Tips: var mer förekommer siffran '1'?
- Vad betyder `lcd.write(1)`? Tips: var mer ser du siffran '1'?
- Vad betyder `delay(1000)`? Tips: se den första lektionen!
- Vad betyder `int kolumn = 0`? Hur läser du det? Tips: det börjar med 'kära dator', och `int` betyder 'heltal'
- Vad betyder `int rad = 0`? Hur läser du det?
- Vad betyder `lcd.setCursor(rad, kolumn)`? Vad anger datorn med `rad` och `kolumn`? Tips: ändra talen för `kolumn` och `rad`


## Program 2: Programmera en rörlig smiley

```
#include <LiquidCrystal.h>

LiquidCrystal lcd(12, 11, 5, 4, 3, 2);

byte smiley[8] = {
  0b00000,
  0b00000,
  0b01010,
  0b00000,
  0b00000,
  0b10001,
  0b01110,
  0b00000
};

int kolumn = 0;
int rad = 0;

void setup() {
  lcd.begin(16, 2);
  lcd.createChar(1, smiley);
}

void loop() {
  ++kolumn;
  if (kolumn == 17) kolumn = 0;
  lcd.clear();
  lcd.setCursor(rad, kolumn);
  lcd.write(1);
  delay(1000);
}
```

### Uppdrag

- Anslut en LCD-skärm, som i föregående lektion
- Ladda upp koden ovan
- Vad ser du?
- Vad betyder `++kolumn`? Tips: ta bort den raden
- Vad betyder `if (kolumn == 17) kolumn = 0`? Tips: ta bort den raden
- Vad betyder `lcd.clear()`? Tips 1: ta bort den raden. Tips 2: vad betyder det engelska ordet 'clear'?
- Vad händer om du ändrar `if (kolumn == 17) kolumn = 0` till `if (kolumn == 9) kolumn = 0`? Prova!
- Vad händer om du ändrar `if (kolumn == 17) kolumn = 0` till `if (kolumn == 17) kolumn = 9`? Prova!
- Låt nu smileyn gå åt höger och nedåt! Det ser likadant ut som när X:et går upp och ner på en skärm med två rader

```
1*3*5*7*9*1*3*
*2*4*6*8*0*2*5
```

