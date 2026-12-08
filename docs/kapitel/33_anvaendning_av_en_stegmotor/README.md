# Lektion 33: Användning av en stegmotor

En stegmotor är en motor som man kan styra noggrant, som kan snurra runt
och som har mycket kraft.
Jämfört med en DC-motor är en stegmotor noggrannare,
eftersom man kan styra en stegmotor stegvis.
Till skillnad från en servomotor kan en stegmotor snurra runt.
Det finns visserligen servomotorer som också kan snurra runt,
men den är mindre kraftig än en stegmotor.

Den största nackdelen med en stegmotor är att den behöver en **drivare**.
En drivare, ofta ett litet kretskort, försörjer stegmotorn och gör
den enklare att använda.

## 33.1. Att bygga elkretsen

Bygg upp den här kretsen (en förstoring finns på nästa sida):

![Schematiskt](anvaendning_av_en_stegmotor_schematic.png)

\pagebreak

Här är förstoringen:

![Schematiskt, zoom](anvaendning_av_en_stegmotor_schematic_zoom.png)

\pagebreak

## 33.2. Att ladda upp koden

Ladda upp den här koden:

```bash
#include <Stepper.h>

const int n_steps_per_rotation{48};

Stepper stepper(n_steps_per_rotation, 8, 9, 10, 11);

void setup()
{
  stepper.setSpeed(500);
}

void loop() 
{
  stepper.step(1);
  delay(1);
}
```

\pagebreak

Om du inte har installerat `Stepper` får du ett felmeddelande som det här:

![Felmeddelande om du inte har installerat `Stepper`](anvaendning_av_en_stegmotor_have_not_installed_stepper.png)

\pagebreak

Installera `Stepper` så här:

![Installera `Stepper`](anvaendning_av_en_stegmotor_install_stepper.png)

## 33.3. Slutuppgift

Få en stegmotor att fungera.
