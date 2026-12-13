# Lektion 44: Anslutning av en ESP32

En Arduino Nano ESP32 är en liten Arduino som har ett ESP32-chip.
I förra lektionen såg vi att den har två stift som ger spänning:
`3V3` (3,3 volt) och `VBUS` (5 volt).

Under den här lektionen ska vi ansluta lysdioder till dem,
utan att programmera.

## 44.1. En lysdiod på 3V3

- Koppla ur USB-kabeln från datorn
- Bygg den här kretsen. Den röda sladden går från `3V3`,
  den svarta sladden går till `GND`
- Sätt tillbaka USB-kabeln i datorn

![En lysdiod på 3V3](44_anslutning_av_en_esp32_3v3.png)

![Smiley med fluga](EmojiBowtie.png) | Det böjda benet på ritningen symboliserar det längre benet på en lysdiod
:-------------:|:----------------------------------------:

Lyser lysdioden?

\pagebreak

### 44.1. Svar

Ja! Elen kan gå från `3V3` till `GND` genom lysdioden och motståndet.

Om inte, kontrollera att det långa benet på lysdioden
är kopplat mot `3V3`. Fråga om hjälp om det fortfarande inte funkar!

## 44.2. En lysdiod på VBUS

- Koppla ur USB-kabeln från datorn
- Flytta sladden från `3V3` till `VBUS`, så här
  (på ritningen är sladden orange)
- Sätt tillbaka USB-kabeln i datorn

![En lysdiod på VBUS](44_anslutning_av_en_esp32_vbus.png)

Lyser lysdioden starkare eller svagare än förut? Varför?

\pagebreak

### 44.2. Svar

Lysdioden lyser **starkare**.

`VBUS` ger 5 volt, och `3V3` ger bara 3,3 volt.
Mer spänning ger mer ström genom lysdioden,
och mer ström ger mer ljus.

![Smiley med solglasögon](EmojiSunglasses.png) | Varför gick lysdioden till skolan? För att bli lite ljusare!
:-------------:|:----------------------------------------:

## 44.3. En knapp och en lysdiod

- Koppla ur USB-kabeln från datorn
- Bygg den här kretsen. Den röda sladden går från `3V3` igen
- Sätt tillbaka USB-kabeln i datorn

![En knapp och en lysdiod på 3V3](44_anslutning_av_en_esp32_button.png)

Hur beter sig lysdioden? Tryck på knappen!

\pagebreak

### 44.3. Svar

Lysdioden lyser bara när du trycker på knappen.

När du trycker på knappen kan elen gå från `3V3` till `GND`
genom knappen, lysdioden och motståndet.
När du släpper knappen är vägen bruten.

## 44.4. Slutuppgift

- Bygg kretsen med en lysdiod på `3V3` och kretsen med
  en lysdiod på `VBUS` och visa dem för någon
- Förklara med egna ord varför lysdioden lyser starkare på `VBUS`
- Bonus: varför får du inte koppla den orange sladden från `VBUS`
  till ett annat stift på din ESP32, t.ex. `D2`?
  Tips: läs förra lektionen igen :-)
