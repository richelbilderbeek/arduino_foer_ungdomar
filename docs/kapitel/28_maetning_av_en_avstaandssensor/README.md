# Lektion 28: Mätning av en avståndssensor

<!-- Part from https://arduinomodules.info/download/ky-032-infrared-obstacle-avoidance-sensor-module-zip-file/ -->

En avståndssensor är en modul som kan känna av om det finns ett föremål
framför den.

Under den här lektionen mäter vi hur den funkar.

## 28.1. Att koppla ett oscilloskop till en avståndssensor

Koppla ett oscilloskop till en avståndssensor.

![Schematiskt](28_maetning_av_en_avstaandssensor_schematic.png)

![På riktigt](28_maetning_av_en_avstaandssensor_real.jpg)

![Smiley med fluga](EmojiBowtie.png) | Man kan också använda oscilloskopets USB-port!
:-------------:|:----------------------------------------:

Man kan använda en kopplingssladd för att koppla oscilloskopets prob
till `OUT` på avståndssensorn.

![Zoom](28_maetning_av_en_avstaandssensor_zoom.jpg)

Hur mycket spänning (dvs. volt) ger avståndssensorn när något
(t.ex. din hand) är nära?

\pagebreak

### 28.1. Svar

I grunden mäter du noll volt: avståndssensorn ger ingen spänning
när något är nära, bortsett från lite brus:

![Mätning](28_maetning_av_en_avstaandssensor_measure_nearby.jpg)

## 28.2. Ett litet problem

Hur mycket spänning (dvs. volt) ger avståndssensorn när något är långt bort?
Vad blir problemet när du kopplar den till en Arduino?

\pagebreak

### 28.2. Svar

Avståndssensorn ger **ibland** fem volt spänning
när något är långt bort.

![Mätning](28_maetning_av_en_avstaandssensor_measure_far.jpg)

Problemet för Arduinon har att göra med det här **ibland**:
Arduinon måste **komma ihåg** att den fick fem volts spänning.

## 28.5 Slutuppgift

- Förklara hur en avståndssensor funkar och visa det på ett oscilloskop
- Förklara vad problemet är med egna ord
