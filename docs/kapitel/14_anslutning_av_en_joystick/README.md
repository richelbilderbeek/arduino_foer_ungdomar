# Lektion 14: Anslutning av en joystick

Under den här lektionen ska vi ansluta en joystick till en RGB-lysdiod!

## 14.1. Att koppla en joystick till en RGB-lysdiod

![Kopplingsschemat](anslutning_av_en_joystick_naiv.png)

> Kopplingsschemat

Koppla ihop enligt schemat och anslut Arduinon till en dator.
Det längsta benet på RGB-lysdioden ska kopplas till GND.

- Vad tror du kommer att hända?
- Om du använder joysticken, vad händer i verkligheten?
- Händer något om du drar i joysticken?
- Händer något om du trycker på joysticken?

\pagebreak

### 14.1. Svar

Att röra på joysticken gör det man kan föreställa sig:
du ska se att lysdioden byter färg mellan rött, grönt och en
blandning av båda.

Om du trycker på joysticken händer ingenting.
Det beror på att knappen i joysticken funkar på ett annat sätt.

## 14.2. Att koppla en joystick till en RGB-lysdiod, igen

![Kopplingsschemat](anslutning_av_en_joystick_smart.png)

> Kopplingsschemat

Bygg om kretsen enligt den här bilden.

Funkar joystickens knapp nu?

\pagebreak

### 14.2. Svar

Japp, nu funkar joystickens knapp.

## 14.3. Hur funkar joystickens knapp?

Kolla på den här bilden:

![Anslutning av en joystick](anslutning_av_en_joystick_knapp_annotated.png)

> All el kommer in genom sladd 1.
> Där väljer den vägen med lägst motstånd.
> Om knappen är nedtryckt har sladd 2 lägst motstånd:
> el kan gå genom knappen utan problem.
> Om knappen inte är nedtryckt har sladd 3 lägst motstånd:
> el kan inte längre gå genom knappen.

\pagebreak

Här kan du se motståndet mellan SW (på joysticken)
och GND (på joysticken), beroende på om joysticken är nedtryckt:

Nedtryckt?|Motstånd mellan GND och SW
-------|--------------------------
Nej       |Stort
Ja        |Litet

El väljer vägen med minst motstånd.
Om knappen är nedtryckt går vägen med minst motstånd genom lysdioden.
Om knappen inte är nedtryckt går vägen med minst motstånd genom joysticken.

Gör:

- Ta ut joysticken (eller ta en annan)
- Kontrollera den här förklaringen med en multimeter

\pagebreak

### 14.3. Svar

Om du mäter motståndet mellan GND (på joysticken) och SW (på joysticken)
får du:

- om knappen är nedtryckt: ett litet värde, typ 0,5 Ohm
- om knappen inte är nedtryckt: 'Inf' eller ett högt värde

## 14.4. Slutuppgift

Ta bort alla sladdar.

Läs igenom slutuppgiften först, för du har 10 minuter på dig.

- Steg 1: Be någon att hålla i provet. Den personen får inte hjälpa dig.

Starta en timer och gör följande:

- Steg 2: Koppla ihop allt igen
- Steg 3: Visa att joysticken funkar, både när du vrider på den och när du trycker på knappen
- Steg 4: Berätta hur elen går genom kretsen när du trycker på knappen och när du inte gör det
