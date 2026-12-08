# Lektion 35: Användning av en kapacitiv knapp

En kapacitiv knapp är inte en vanlig knapp,
utan en koppling som man kan trycka på utan mekaniska delar.

Under den här lektionen använder vi en.

## 35.1 Att installera biblioteket

Vi behöver ett bibliotek (dvs. kod skriven av andra)
som heter `CapacitiveSensor`.

Kanske har du redan installerat det:
gå till `Examples` i Arduino IDE.
Om du ser `CapacitiveSensor`, är biblioteket redan installerat!

![Om du ser `CapacitiveSensor` är biblioteket redan installerat!](anvaendning_av_en_kapacitiv_knapp_examples.png)

\pagebreak

Om `CapacitiveSensor` inte är installerat gör du så här:

- Klicka på `Sketch | Import Library | Manage libraries` i Arduino IDE

![Klicka på `Sketch | Import Library | Manage libraries` i Arduino IDE](anvaendning_av_en_kapacitiv_knapp_manage_libraries.png)

\pagebreak

- Leta efter `CapacitiveSensor`:

![Leta efter `CapacitiveSensor`](anvaendning_av_en_kapacitiv_knapp_search_capacitive.png)

\pagebreak

- Klicka på 'Install':

![Klicka på 'Install'](anvaendning_av_en_kapacitiv_knapp_install_capacitive.png)

\pagebreak

- Nu är biblioteket installerat!

![Nu är biblioteket installerat](anvaendning_av_en_kapacitiv_knapp_installed_capacitive.png)

\pagebreak

## 35.2. Att använda en kapacitiv knapp

Koppla en Arduino till två motstånd.
Motstånden ska vara på 1 miljon Ohm (1 MOhm)
och tusen Ohm (1 kOhm).

![Kopplingsschema](anvaendning_av_en_kapacitiv_knapp_schematic.png)

Mellan motstånden sätter du en sladd eller något annat som kan
leda el (aluminiumfolie är kanon!).

\pagebreak

Ladda upp följande kod till Arduinon:

```c++
#include <CapacitiveSensor.h>

const int pin_sensor = 2;
const int pin_hjaelp = 4;
CapacitiveSensor cap_sensor = CapacitiveSensor(pin_hjaelp, pin_sensor);

void setup()
{
  Serial.begin(9600);
}

void loop()
{
  const int n_maetningar = 10;
  const int vaerde = cap_sensor.capacitiveSensor(n_maetningar);
  Serial.println(vaerde);
  delay(100);
}
```

Vad visar 'Serial Plotter'?

\pagebreak

### 35.2. Svar

Om allt är som det ska visar 'Serial Plotter' ett värde som
går uppåt när du är nära och nedåt när du är längre bort:

![Så här bör det se ut](anvaendning_av_en_kapacitiv_knapp_serial_plotter.png)

Det coola är att du inte behöver röra något! Bara att vara nära räcker!

## 35.3. Att finjustera

Antagligen ser din graf annorlunda ut.

Det finns några sätt att förbättra hur din krets beter sig:

## 35.3.1. Tryck på resetknappen på Arduinon och gå därifrån

Om du trycker på resetknappen på Arduinon
kalibrerar Arduinon sig.
Om du snabbt går därifrån efter att du har tryckt
kan det bli bättre.

## 35.3.2. Använd aluminiumfolie

Att koppla sladden i mitten till en bit aluminiumfolie kan förbättra resultatet.

![Med aluminiumfolie](anvaendning_av_en_kapacitiv_knapp_2.jpg)

\pagebreak

## 35.3.3. Använd ett större motstånd

Att använda ett ännu större motstånd i stället för 1 MOhm,
t.ex. 100 MOhm (brunt, svart, violett, guld),
kan förbättra resultatet.

## 35.4. Slutuppgift

- Lägg till en lysdiod. Skriv kod som gör något med den kapacitiva sensorn.
  Det behöver inte vara för svårt, t.ex. att lysdioden lyser
  i 5 sekunder efter att en person har kommit nära.
