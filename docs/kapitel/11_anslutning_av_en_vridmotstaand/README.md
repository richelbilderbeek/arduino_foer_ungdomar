# Lektion 11: Anslutning av ett vridmotstånd

Under den här lektionen ska vi ansluta ett vridmotstånd till en Arduino!

## 11.1. Anslut lysdioden och vridmotståndet

Bygg den här kretsen:

![Krets 11.1](anslutning_av_en_vridmotstaand_1.png)

- Koppla ur USB-kabeln från datorn, så att Arduinon inte längre har ström
- Montera kretsen enligt bilden
- Sätt tillbaka USB-kabeln i datorn

![Smiley med fluga](EmojiBowtie.png) | Det böjda benet på ritningen symboliserar det längre benet på en lysdiod
:-------------:|:----------------------------------------:

Lyser lysdioden? Gör vridmotståndet något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.1. Svar

Elen kan gå från `5V` till 5-voltsskenan, genom lysdioden och motståndet,
till jordskenan och till `GND`.

Så ja, lysdioden lyser! Om inte, fråga om hjälp!

Vridmotståndet gör dock ingenting: vad du än gör blir det ingen skillnad.

## 11.2. Krets 2

Kolla på den här kretsen:

![Krets 11.2](anslutning_av_en_vridmotstaand_2.png)

Nu används vridmotståndet!

Lyser lysdioden? Gör vridmotståndet något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.2. Svar

Lysdioden lyser starkast när du vrider vridmotståndet helt till
vänster (dvs. moturs).
Ju mer du vrider vridmotståndet till höger (dvs. medurs), desto
svagare lyser lysdioden.

Så ja, det funkar! Om inte, fråga om hjälp!

## 11.3. Krets 3

Kolla på den här kretsen:

![Krets 11.3](anslutning_av_en_vridmotstaand_3.png)

Nu får vridmotståndet el på det vänstra benet
och leder elen vidare med det högra benet till lysdioden.

Lyser lysdioden? Gör vridmotståndet något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.3. Svar

Nu funkar det inte: lysdioden kommer aldrig att lysa ordentligt. Om du har tur lyser lysdioden
litegrann. Att vrida gör ingenting.

Att vrida gör ingenting, eftersom motståndet mellan det vänstra och högra benet
på vridmotståndet alltid är detsamma.

## 11.4. Krets 4

Kolla på den här kretsen:

![Krets 11.4](anslutning_av_en_vridmotstaand_4.png)

Nu får vridmotståndet el på det mittersta benet
och leder elen vidare med det högra benet till lysdioden.

Lyser lysdioden? Gör vridmotståndet något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.4. Svar

Lysdioden lyser starkast när du vrider vridmotståndet helt till
höger (dvs. medurs).
Ju mer du vrider vridmotståndet till vänster (dvs. moturs), desto
svagare lyser lysdioden.

Så ja, det funkar! Om inte, fråga om hjälp!

## 11.5. Krets 5

Kolla på den här kretsen:

![Krets 11.5](anslutning_av_en_vridmotstaand_5.png)

Nu finns det två vridmotstånd!

Lyser lysdioden? Gör vridmotstånden något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.5. Svar

Lysdioden lyser starkast när du vrider **båda vridmotstånden** helt till
vänster (dvs. moturs).
Ju mer du vrider ett av eller båda vridmotstånden till höger (dvs. medurs), desto
svagare lyser lysdioden.

Så ja, det funkar! Om inte, fråga om hjälp!

## 11.6. Krets 6

Kolla på den här kretsen:

![Krets 11.6](anslutning_av_en_vridmotstaand_6.png)

Lyser lysdioden? Gör vridmotstånden något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.6. Svar

Lysdioden lyser starkast när du vrider det vänstra vridmotståndet helt till
vänster (dvs. moturs) och högra vridmotståndet helt till
höger (dvs. medurs).
Ju mer du vrider vridmotstånden åt andra hållet, desto
svagare lyser lysdioden.

Så ja, det funkar! Om inte, fråga om hjälp!

## 11.7. Krets 7

Kolla på den här kretsen:

![Krets 11.7](anslutning_av_en_vridmotstaand_7.png)

Nu finns det två vridmotstånd som är kopplade på ett annat sätt.

Lyser lysdioden? Gör vridmotstånden något? Varför tror du det?

Bygg ihop kretsen och kontrollera!

\pagebreak

### 11.7. Svar

Lysdioden lyser starkast när du vrider **båda vridmotstånden** helt till
höger (dvs. medurs).
Ju mer du vrider ett av eller båda vridmotstånden till vänster (dvs. moturs), desto
svagare lyser lysdioden.

Så ja, det funkar! Om inte, fråga om hjälp!

## 11.8. Slutuppgift

Hämta:

- 1 dator
- 1 Arduino
- 1 USB-sladd
- 1 kopplingsdäck
- 2 vridmotstånd
- 1 motstånd på 1 000 Ohm
- 1 lysdiod
- tillräckligt många sladdar

Läs igenom slutuppgiften först, för du har 10 minuter på dig.

- Steg 1: Be någon att examinera dig. Den personen får inte hjälpa dig.

Starta en timer på 10 minuter och gör följande:

- Steg 2: Bygg upp den sista kretsen från början och visa att den funkar
