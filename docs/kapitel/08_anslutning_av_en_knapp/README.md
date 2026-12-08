# Lektion 8: Anslutning av en knapp

Under den här lektionen ska vi ansluta en knapp till en Arduino!

## 8.1. Koppla in lysdioden och knappen

Bygg den här kretsen:

![Krets 8.1](anslutning_av_en_knapp_1.png)

- Koppla ur USB-kabeln från datorn, så att Arduinon inte längre har ström
- Montera kretsen enligt bilden
- Sätt tillbaka USB-kabeln i datorn

![Smiley med fluga](EmojiBowtie.png) | Det böjda benet på ritningen symboliserar det längre benet på en lysdiod
:-------------:|:----------------------------------------:

Lyser lysdioden? Gör knappen något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.1. Svar

Elen kan gå från `5V` till 5-voltsskenorna, genom lysdioden och motståndet,
genom jordskenorna och till `GND`.

Så ja, lysdioden lyser! Om inte, fråga om hjälp!

Knappen gör dock ingenting: det spelar ingen roll om du trycker ner den eller inte.

\pagebreak

## 8.2. Krets 2

Kolla på den här kretsen:

![Krets 8.2](anslutning_av_en_knapp_2.png)

Nu används knappen!

Lyser lysdioden? Gör knappen något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.2. Svar

Lysdioden ska alltid lysa: de vänstra benen på knappen är sammanlänkade!

Om inte, fråga om hjälp!

## 8.3. Krets 3

Kolla på den här kretsen:

![Krets 8.3](anslutning_av_en_knapp_3.png)

Nu är sladden mellan lysdioden och knappen ansluten vid det nedre högra hörnet på knappen.

Lyser lysdioden? Gör knappen något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.3. Svar

Nu funkar knappen som tänkt: lysdioden kommer att lysa om du trycker på knappen.

Så ja, det funkar! Om inte, fråga om hjälp!

## 8.4. Krets 4

Kolla på den här kretsen:

![Krets 8.4](anslutning_av_en_knapp_4.png)

Nu sitter den blå sladden mellan lysdioden och knappen vid det övre högra hörnet på knappen.

Lyser lysdioden? Gör knappen något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.4. Svar

Knappen funkar fortfarande bra: lysdioden kommer att lysa om du trycker på knappen.

Så ja, det funkar! Om inte, fråga om hjälp!

## 8.5. Krets 5

Kolla på den här kretsen:

![Krets 8.5](anslutning_av_en_knapp_5.png)

Nu är sladden mellan `+`-skenan och knappen ansluten vid det nedre vänstra hörnet på knappen.

Lyser lysdioden? Gör knappen något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.5. Svar

Knappen funkar fortfarande bra: lysdioden kommer att lysa om du trycker på knappen.

Om den inte gör det, fråga om hjälp!

## 8.6. Krets 6

Kolla på den här kretsen:

![Krets 8.6](anslutning_av_en_knapp_6.png)

Nu finns det två knappar!

Lyser lysdioden? Gör knapparna något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.6. Svar

Knapparna funkar som de ska: om du trycker på båda
kommer lysdioden att lysa.

Så ja, det funkar! Om inte, fråga om hjälp!

## 8.7. Krets 7

Kolla på den här kretsen:

![Krets 8.7](anslutning_av_en_knapp_7.png)

Nu finns det två knappar som är kopplade på ett annat sätt.

Lyser lysdioden? Gör knapparna något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 8.7. Svar

Knapparna funkar som de ska: om du trycker på **någon av dem**
kommer lysdioden att lysa.

Så ja, det funkar! Om inte, fråga om hjälp!

## 8.8. Slutuppgift

Material som krävs:

- 1 dator
- 1 Arduino
- 1 USB-sladd
- 1 kopplingsdäck
- 4 knappar
- 2 motstånd på 1 000 Ohm
- 2 lysdioder
- lagom många sladdar

Läs igenom slutuppgiften först, efter det har du 10 minuter på dig.

- Steg 1: Be någon att examinera dig. Den personen får inte hjälpa dig.

Starta en timer på 10 minuter och gör följande:

- Steg 2: Bygg upp en krets med fyra knappar och två lysdioder.
  Den vänstra lysdioden måste lysa när du trycker på **minst en**
  av de två knapparna längst till vänster.
  Den högra lysdioden måste lysa när du trycker på **båda**
  knapparna längst till höger.
