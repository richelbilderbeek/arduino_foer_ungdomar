# Lektion 15: Användning av en joystick

Under den här lektionen ska vi använda en joystick!

## 15.1. Elkretsen

![Kopplingsschemat](anvaendning_av_en_joystick_schema.png)

> Kopplingsschemat

Koppla ihop enligt schemat och anslut Arduinon till en dator.
Det längsta benet på RGB-lysdioden ska kopplas till GND.

\pagebreak

## 15.2. En lysdiod

Ladda upp den här koden:

```c++
const int pin_joy_x{A0};
const int pin_led_r{9};

void setup() {
  pinMode(pin_joy_x, INPUT);
  pinMode(pin_led_r, OUTPUT);
}

void loop() {
  const int joy_x{analogRead(pin_joy_x)};
  const int ljus_styrka_r{joy_x / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
}
```

Kör koden och rör joysticken. Vad ser du?

\pagebreak

### 15.2. Svar

Om du inte rör joysticken är färgen röd, grön eller blå:
det beror på vilken typ av RGB-lysdiod du har (helst röd, eftersom det
stämmer med koden).
Om du rör joysticken i ena riktningen kan du ändra ljusstyrkan.
Om du rör joysticken i den andra riktningen ändras ingenting.

## 15.3. Vad koden betyder

Läs igenom koden.

Kan du översätta varje rad till svenska?

### 15.3. Svar

```c++
const int pin_joy_x{A0};
```

> Kära dator, kom ihåg en variabel som heter `pin_joy_x`, som
> är ett heltal som inte kan ändras, med startvärdet `A0`

```c++
const int pin_led_r{9};
```

> Kära dator, kom ihåg en variabel som heter `pin_led_r`, som
> är ett heltal som inte kan ändras, med startvärdet `9`

```c++
void setup() {}
```

> Kära dator, gör det som står inom måsvingarna
> en gång i början av programmet

\pagebreak

```c++
pinMode(pin_joy_x, INPUT);
```

> Kära dator, Arduinons stift `pin_joy_x` är till för att mäta el

```c++
pinMode(pin_led_r, OUTPUT);
```

> Kära dator, Arduinons stift `pin_led_r` är till för att skicka ut el

```c++
void loop() {}
```

> Kära dator, gör det som står inom måsvingarna
> för evigt, efter att `setup` är klar

```c++
const int joy_x{analogRead(pin_joy_x)};
```

> Kära dator, kom ihåg en variabel som heter `joy_x`, som
> är ett heltal som inte kan ändras, med startvärdet
> det som Arduinon läser av på stift `pin_joy_x`

```c++
const int ljus_styrka_r{joy_x / 4};
```

> Kära dator, kom ihåg en variabel som heter `ljus_styrka_r`, som
> är ett heltal som inte kan ändras, med startvärdet
> `joy_x` delat med fyra

```c++
analogWrite(pin_led_r, ljus_styrka_r);
```

> Kära dator, skicka `ljus_styrka_r` el till Arduinons stift `pin_led_r`

## 15.4. Två lysdioder

Lägg till:

- en variabel som heter `pin_joy_y` med startvärdet `A1`
- en variabel som heter `pin_led_g` med startvärdet `10`
- Få den andra riktningen på joysticken att ändra en annan färg,
  på samma sätt som den första riktningen ändrar den första färgen

\pagebreak

### 15.4. Svar

```c++
const int pin_joy_x{A0};
const int pin_joy_y{A1};
const int pin_led_r{9};
const int pin_led_g{10};


void setup() {
  pinMode(pin_joy_x, INPUT);
  pinMode(pin_joy_y, INPUT);
  pinMode(pin_led_r, OUTPUT);
  pinMode(pin_led_g, OUTPUT);
}

void loop() {
  const int joy_x{analogRead(pin_joy_x)};
  const int joy_y{analogRead(pin_joy_y)};
  const int ljus_styrka_r{joy_x / 4};
  const int ljus_styrka_g{joy_y / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
  analogWrite(pin_led_g, ljus_styrka_g);
}
```

## 15.5. Tre lysdioder

Lägg till:

- en variabel som heter `pin_joy_sw` med startvärdet `A2`
- en variabel som heter `pin_led_b` med startvärdet `11`
- Få joystickens knapp att ändra en annan färg,
  på samma sätt som den första riktningen ändrar den första färgen

\pagebreak

### 15.5. Svar

```c++
const int pin_joy_x{A0};
const int pin_joy_y{A1};
const int pin_joy_sw{A2};
const int pin_led_r{9};
const int pin_led_g{10};
const int pin_led_b{11};


void setup() {
  pinMode(pin_joy_x, INPUT);
  pinMode(pin_joy_y, INPUT);
  pinMode(pin_joy_sw, INPUT);
  pinMode(pin_led_r, OUTPUT);
  pinMode(pin_led_g, OUTPUT);
  pinMode(pin_led_b, OUTPUT);
}

void loop() {
  const int joy_x{analogRead(pin_joy_x)};
  const int joy_y{analogRead(pin_joy_y)};
  const int joy_sw{analogRead(pin_joy_sw)};
  const int ljus_styrka_r{joy_x / 4};
  const int ljus_styrka_g{joy_y / 4};
  const int ljus_styrka_b{joy_sw / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
  analogWrite(pin_led_g, ljus_styrka_g);
  analogWrite(pin_led_b, ljus_styrka_b);
}
```

\pagebreak

## 15.6. Slutuppgift

Ta bort alla sladdar.

Läs igenom slutuppgiften först, för du har 10 minuter på dig.

- Steg 1: Be någon att hålla i provet. Den personen får inte hjälpa dig.

Starta en timer och gör följande:

- Steg 2: Koppla ihop allt igen
- Steg 3: Visa att joysticken funkar, både när du vrider på den och när du trycker på knappen
