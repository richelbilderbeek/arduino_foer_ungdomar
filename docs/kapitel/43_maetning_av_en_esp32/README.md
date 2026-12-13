# Lektion 43: Mätning av en ESP32

En ESP32 är ett litet datorchip som kan prata via wifi och Bluetooth.
En Arduino Nano ESP32 är en liten Arduino som har ett ESP32-chip.

Under den här lektionen mäter vi hur den funkar.

![Smiley med solglasögon](EmojiSunglasses.png) | Varför är ESP32 så populär? Den har så många kontakter!
:-------------:|:----------------------------------------:

## 43.1. Att hitta stiften

Titta på din Nano ESP32. Hitta stiften `3V3`, `VBUS` och `GND`.

![En Arduino Nano ESP32](43_maetning_av_en_esp32_3v3.png)

En Arduino Uno har ett stift som heter `5V`.
Finns det ett `5V`-stift på en Nano ESP32?

\pagebreak

### 43.1. Svar

Nej! En Nano ESP32 har inget stift som heter `5V`.
Det finns ett stift som heter `VBUS` i stället.

## 43.2. Att mäta 3V3

- Koppla in din Nano ESP32 i datorn med en USB-kabel
- Ställ multimetern på att mäta volt (`V`)
- Håll den svarta proben på `GND` och den röda proben på `3V3`

![Mät 3V3](43_maetning_av_en_esp32_3v3.png)

Hur mycket spänning (dvs. volt) mäter du?

\pagebreak

### 43.2. Svar

Du mäter ungefär 3,3 volt:

![3V3 ger 3,3 volt](43_maetning_av_en_esp32_3v3_answer.png)

Det är därför stiftet heter `3V3`: 3 volt och 3 tiondelar.

![Smiley med fluga](EmojiBowtie.png) | ESP32 äter bara 3,3 volt. Den är på diet!
:-------------:|:----------------------------------------:

## 43.3. Att mäta VBUS

Håll den svarta proben på `GND` och den röda proben på `VBUS`.

![Mät VBUS](43_maetning_av_en_esp32_vbus.png)

Hur mycket spänning (dvs. volt) mäter du?

\pagebreak

### 43.3. Svar

Du mäter ungefär 5 volt:

![VBUS ger 5 volt](43_maetning_av_en_esp32_vbus_answer.png)

`VBUS` får sin el direkt från USB-kabeln.
En USB-kabel ger 5 volt.

![Smiley med solglasögon](EmojiSunglasses.png) | Om du inte använder USB-kabeln ger `VBUS` ingen spänning alls!
:-------------:|:----------------------------------------:

## 43.4. Ett litet problem

En Arduino Uno använder 5 volt på sina stift.
En ESP32 använder bara 3,3 volt på sina stift.

Vad kan hända om du kopplar 5 volt till ett stift på en ESP32,
till exempel till stift `D2`?

\pagebreak

### 43.4. Svar

ESP32-chipet kan gå sönder!
Stiften på en ESP32 tål bara 3,3 volt.

Därför: koppla **aldrig** 5 volt (eller `VBUS`)
till ett stift på en ESP32.

![Smiley med fluga](EmojiBowtie.png) | Många sensorer från de tidigare lektionerna använder 5 volt. Var försiktig när du kopplar dem till en ESP32!
:-------------:|:----------------------------------------:

## 43.5. Slutuppgift

- Mät spänningen på `3V3` och `VBUS` och visa det för någon
- Förklara med egna ord varför man aldrig ska koppla 5 volt
  till ett stift på en ESP32
