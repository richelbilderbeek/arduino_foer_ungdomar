# Lektion 18: Användning av en LDR

Under den här lektionen ska vi använda en LDR!

## 18.1. Elkretsen

![Användning av en LDR](anvaendning_av_en_ldr_3.png)

Koppla ihop enligt schemat och anslut Arduinon till en dator.
Det längsta benet på RGB-lysdioden ska kopplas till GND.

\pagebreak

## 18.2. En lysdiod

Ladda upp den här koden:

```c++
const int pin_ldr_1{A0};
const int pin_led_r{9};

void setup() {
  pinMode(pin_ldr_1, INPUT);
  pinMode(pin_led_r, OUTPUT);
}

void loop() {
  const int ldr_1{analogRead(pin_ldr_1)};
  const int ljus_styrka_r{ldr_1 / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
}
```

Kör koden och skugga LDR:erna. Vad ser du?

\pagebreak

### 18.2. Svar

Det är bara en färg på lysdioden som ändras.

![Dator](EmojiComputer.png) | Det är så du har programmerat den just nu!
:-------------:|:----------------------------------------:

Om du skuggar den första LDR:en lyser den första färgen starkare eller svagare.

![Smiley med fluga](EmojiBowtie.png) | Det kan vara knepigt att få alla färger på en RGB-lysdiod att funka!
:-------------:|:----------------------------------------:

![Smiley med solglasögon](EmojiSunglasses.png) | Du kan använda tre vanliga lysdioder också!
:-------------:|:----------------------------------------:

## 18.3. Vad koden betyder

Läs igenom koden.

Kan du översätta varje rad till svenska?

### 18.3. Svar

```c++
const int pin_ldr_1{A0};
```

> Kära dator, kom ihåg en variabel som heter `pin_ldr_1`, som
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
pinMode(pin_ldr_1, INPUT);
```

> Kära dator, Arduinons stift `pin_ldr_1` är till för att mäta el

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
const int ldr_1{analogRead(pin_ldr_1)};
```

> Kära dator, kom ihåg en variabel som heter `ldr_1`, som
> är ett heltal som inte kan ändras, med startvärdet
> det som Arduinon läser av på stift `pin_ldr_1`

```c++
const int ljus_styrka_r{ldr_1 / 4};
```

> Kära dator, kom ihåg en variabel som heter `ljus_styrka_r`, som
> är ett heltal som inte kan ändras, med startvärdet
> `ldr_1` delat med fyra

```c++
analogWrite(pin_led_r, ljus_styrka_r);
```

> Kära dator, skicka `ljus_styrka_r` el till Arduinons stift `pin_led_r`

## 18.4. Två lysdioder

Lägg till:

- en variabel som heter `pin_ldr_2` med startvärdet `A1`
- en variabel som heter `pin_led_g` med startvärdet `10`
- Få den andra LDR:en att ändra en annan färg,
  på samma sätt som den första LDR:en ändrar den första färgen

\pagebreak

### 18.4. Svar

```c++
const int pin_ldr_1{A0};
const int pin_ldr_2{A1};
const int pin_led_r{9};
const int pin_led_g{10};


void setup() {
  pinMode(pin_ldr_1, INPUT);
  pinMode(pin_ldr_2, INPUT);
  pinMode(pin_led_r, OUTPUT);
  pinMode(pin_led_g, OUTPUT);
}

void loop() {
  const int ldr_1{analogRead(pin_ldr_1)};
  const int ldr_2{analogRead(pin_ldr_2)};
  const int ljus_styrka_r{ldr_1 / 4};
  const int ljus_styrka_g{ldr_2 / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
  analogWrite(pin_led_g, ljus_styrka_g);
}
```

## 18.5. Tre lysdioder

Lägg till:

- en variabel som heter `pin_ldr_3` med startvärdet `A2`
- en variabel som heter `pin_led_b` med startvärdet `11`
- Få den tredje LDR:en att ändra en annan färg,
  på samma sätt som den första LDR:en ändrar den första färgen

\pagebreak

### Svar

```c++
const int pin_ldr_1{A0};
const int pin_ldr_2{A1};
const int pin_ldr_3{A2};
const int pin_led_r{9};
const int pin_led_g{10};
const int pin_led_b{11};


void setup() {
  pinMode(pin_ldr_1, INPUT);
  pinMode(pin_ldr_2, INPUT);
  pinMode(pin_ldr_3, INPUT);
  pinMode(pin_led_r, OUTPUT);
  pinMode(pin_led_g, OUTPUT);
  pinMode(pin_led_b, OUTPUT);
}

void loop() {
  const int ldr_1{analogRead(pin_ldr_1)};
  const int ldr_2{analogRead(pin_ldr_2)};
  const int ldr_3{analogRead(pin_ldr_3)};
  const int ljus_styrka_r{ldr_1 / 4};
  const int ljus_styrka_g{ldr_2 / 4};
  const int ljus_styrka_b{ldr_3 / 4};
  analogWrite(pin_led_r, ljus_styrka_r);
  analogWrite(pin_led_g, ljus_styrka_g);
  analogWrite(pin_led_b, ljus_styrka_b);
}
```

\pagebreak

## 18.6. Slutuppgift

Ta bort alla sladdar.

Läs igenom slutuppgiften först, för du har 15 minuter på dig.

1. Be någon att hålla i provet. Den personen får inte hjälpa dig.

Starta en timer och gör följande:

1. Koppla ihop allt igen
1. Visa att alla LDR:er funkar
