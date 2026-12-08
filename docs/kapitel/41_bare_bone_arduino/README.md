# Lektion 41: Bare-bone Arduino

Om du vill bygga maskiner på riktigt,
vill du inte längre att en hel Arduino ska sitta inne i maskinen.
I stället vill du bara använda det som är absolut nödvändigt.
Den absolut minsta delen av en Arduino kallas en 'bare-bone Arduino',
en 'skelett-Arduino'.

## 41.1. Anslutning

Bygg den här kretsen. Det finns också ett kopplingsschema på nästa sida.

![Anslutning av en bare-bone Arduino](bare_bone_anslutning.png)

> Anslutning av en bare-bone Arduino

\pagebreak

Kopplingsschemat:

Från                             | Till
---------------------------------|--------------------------------
Chip, översidan, 7:e             | GND
Chip, översidan, 8:e             | 5V
Chip, översidan, 9:e             | 5V
Chip, undersidan, 7:e            | 5V
Chip, undersidan, 8:e            | GND
Chip, undersidan, 9:e            | Kristall (16 MHz) ena sidan
Chip, undersidan, 10:e           | Kristall (16 MHz) andra sidan
Kristall (16 MHz) ena sidan      | Kondensator 1 (22 pF) ena sidan
Kristall (16 MHz) andra sidan    | Kondensator 2 (22 pF) ena sidan
Kondensator 1 (22 pF) andra sidan| GND
Kondensator 2 (22 pF) andra sidan| GND

\pagebreak
För att få 5 volts spänning använder du antingen en Arduino eller
en strömförsörjning för kopplingsdäck.

Om du använder en Arduino kopplar du Arduinon till en dator och använder
stiftet `5V` för 5 volt och stiftet `GND` för jord.

Om du använder en strömförsörjning för
kopplingsdäck, t.ex. Electro:kits EKM008 (bild här nedanför),
se till att `+` på strömförsörjningen används för 5 volt på kopplingsdäcket
(och att `-` används för jord).

![[Electro:kits strömförsörjning EKM008](https://www.electrokit.com/en/stromforsorjning-for-kopplingsdack-3.3/5v-usb-c)](de53_EKM008-1.png)

## 41.2. Slutuppgift

Koppla in en bare-bone Arduino och övertyga dig om att den funkar.
