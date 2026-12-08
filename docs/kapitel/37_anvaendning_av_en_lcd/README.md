# Lektion 37: Användning av en LCD

En LCD är en komponent som visar saker, som bokstäver och symboler.
LCD är en förkortning av 'Liquid Crystal Display',
som är engelska för 'flytande kristall-skärm'.

![ArduinoInvaders är ett spel som fungerar med en LCD](ArduinoInvaders.jpg)

\pagebreak

## 37.1 Anslut en LCD

Anslut en LCD så här:

![Anslutning av en LCD](anvaendning_av_en_lcd_schematic.png)

- Den röda sladden går förstås till 5V

Vridmotståndet används för att justera kontrasten på LCD-skärmen.

\pagebreak

### 37.2. Installera biblioteket `LiquidCrystal`

Installera biblioteket `LiquidCrystal`:

Klicka på 'Sketch | Include library | Manage libraries'.

![Klicka på 'Sketch | Include library | Manage libraries'.](anvaendning_av_en_lcd_manage_libraries.png)

\pagebreak

Skriv `LiquidCrystal` i sökrutan (i det övre högra hörnet) och klicka
på 'Install'.

![Skriv `LiquidCrystal` i sökrutan och klicka på 'Install'](anvaendning_av_en_lcd_install_liquidcrystal.png)

### 37.3. Att programmera en LCD

När du har installerat biblioteket `LiquidCrystal`
finns det många exempelprogram i Arduino IDE, under `File | Examples | LiquidCrystal`.

\pagebreak

Kör det enklaste: `File | Examples | LiquidCrystal | HelloWorld`:

```c++
#include <LiquidCrystal.h>

LiquidCrystal lcd(12, 11, 5, 4, 3, 2);

void setup() {
  lcd.begin(16, 2);
  lcd.print("hello, world!");
}

void loop() {
  lcd.setCursor(0, 1);
  lcd.print(millis()/1000);
}
```

Det här gör att du kan få text på skärmen.

![Smiley med fluga](EmojiBowtie.png) | Det här är ett så kallat 'Hello World'-program
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Ett 'Hello World'-program används för att testa om saker funkar
:-------------:|:----------------------------------------:


\pagebreak

## 37.4. Ett eget tecken

Ett svårare exempel är `File | Examples | LiquidCrystal | CustomCharacter`:

```c++
#include <LiquidCrystal.h>

LiquidCrystal lcd(12, 11, 5, 4, 3, 2);

byte heart[8] = {
  0b00000,
  0b01010,
  0b11111,
  0b11111,
  0b11111,
  0b01110,
  0b00100,
  0b00000
};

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
```

\pagebreak

```c++
void setup() {
  lcd.createChar(1, heart);
  lcd.createChar(2, smiley);
  lcd.begin(16, 2);
  lcd.print("I ");
  lcd.write(1);
  lcd.print(" Arduino! ");
  lcd.write(2);

}

void loop() {}
```

Det här gör att du kan få dina egna figurer på skärmen.

## 37.5 Slutuppgift

- Få en Arduino och en LCD att funka
- Skriv ett program med en text och ett eget tecken

