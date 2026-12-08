# Lektion 12: Användning av ett vridmotstånd

Under den här lektionen ska vi ansluta vridmotstånd till en Arduino!

## 12.1. Krets 1

Bygg upp den här kretsen:

![12.1. Krets 1](anvaendning_av_en_vridmotstaand_1.png)

Borde lysdioderna lysa hela tiden? Gör vridmotstånden något?

\pagebreak

### 12.1. Svar

Båda lysdioderna ska lysa hela tiden.
Vridmotstånden gör ingenting.
Nu vet vi säkert att lysdioderna funkar!

Om inte, fråga om hjälp!

## 12.2. Krets 2

Bygg upp den här kretsen:

![12.2. Krets 2](anvaendning_av_en_vridmotstaand_2.png)

Borde lysdioderna lysa hela tiden? Gör vridmotstånden något?

\pagebreak

### 12.2. Svar

Den högra lysdioden ska lysa om det högra vridmotståndet är vridet
helt till vänster (dvs. moturs).
Den vänstra lysdioden ska lysa om det vänstra vridmotståndet är vridet
helt till höger (dvs. medurs).
Nu vet vi säkert att vridmotstånden funkar!

Om inte, fråga om hjälp!

## 12.3. Krets 3

Bygg upp den här kretsen:

![12.3. Krets 3](anvaendning_av_en_vridmotstaand_3.png)

Borde lysdioderna lysa hela tiden? Gör vridmotstånden något?

\pagebreak

### 12.3. Svar

Lysdioderna lyser aldrig, eftersom de inte får några 5 V.
Vridmotstånden gör ingenting.

## 12.4. Kod 1

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A0));
}
```

Efter uppladdningen klickar du på 'Tools | Serial Plotter':

![Klicka på 'Tools | Serial Plotter'](anvaendning_av_en_vridmotstaand_serial_plotter.png)

Vad ser du när du vrider vridmotstånden åt vänster?
Vad ser du när du vrider vridmotstånden åt höger?
Varför är det så?

\pagebreak

### 12.4. Svar

![12.4. Serial Plotter visar att värdena ändras](anvaendning_av_en_vridmotstaand_serial_plot_1.png)

När du vrider det vänstra vridmotståndet ändras värdena i Serial Plotter.
Det beror på att det här vridmotståndet används i programmet: det är
kopplat till stiftet `A0`.

Det högra vridmotståndet gör ingenting: vi använder aldrig `A1` i programmet.

## 12.5. Kod 2

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A1, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A1));
}
```

Vad gissar du att du kommer att se när du vrider det vänstra vridmotståndet?
Vad gissar du att du kommer att se när du vrider det högra vridmotståndet?
Varför trodde du det?

\pagebreak

### 12.5. Svar

![12.5. Serial Plotter visar att värdena inte ändras](anvaendning_av_en_vridmotstaand_serial_plot_2.png)

Det vänstra vridmotståndet gör ingenting, eftersom det inte används
i programmet.

När du vrider det högra vridmotståndet ändras värdena i Serial Plotter.
Det beror på att det här vridmotståndet används i programmet: det är
kopplat till stiftet `A1`.
Skillnaden är att värdena i Serial Plotter går åt andra hållet när du vrider
det här vridmotståndet, jämfört med det andra vridmotståndet.

## 12.6. Kod 3

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.print(analogRead(A0));
  Serial.print(",");
  Serial.println(analogRead(A1));
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 12.6. Svar

![12.6. Serial Plotter visar två linjer](anvaendning_av_en_vridmotstaand_serial_plot_3.png)

Nu ser du båda linjerna i Serial Plotter samtidigt.

## 12.7. Krets 4

Bygg upp den här kretsen:

![12.7. Krets 4](anvaendning_av_en_vridmotstaand_4.png)

Ladda upp koden igen och kolla i Serial Plotter.
Kan du gissa hur Serial Plotter ser ut nu? Varför?

\pagebreak

### 12.7. Svar

![12.7. Svar](anvaendning_av_en_vridmotstaand_serial_plot_4.png)

Nu har båda vridmotstånden samma effekt på värdena i Serial Plotter.
På det här sättet funkar vridmotstånden som man tror att de ska.

## 12.8. Krets 5

Bygg upp den här kretsen:

![12.8. Krets 5](anvaendning_av_en_vridmotstaand_5.png)

Ladda upp koden igen och kolla i Serial Plotter.
Kan du gissa vad lysdioderna ska göra nu? Varför?

\pagebreak

### 12.8. Svar

Lysdioderna gör fortfarande ingenting, eftersom de aldrig används i koden.

## 12.9. Kod 4

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(10, OUTPUT);
  pinMode(11, OUTPUT);
}

void loop()
{
  analogWrite(10, analogRead(A0));
  analogWrite(11, analogRead(A1));
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 12.9. Svar

Nu funkar det vänstra vridmotståndet som en dimmer för den vänstra lysdioden.
Samma sak gäller för det högra vridmotståndet och den högra lysdioden.

## 12.10. Slutuppgift

Hämta:

- 1 dator
- 1 Arduino
- 1 USB-sladd
- 1 kopplingsdäck
- 2 motstånd på 1 000 Ohm
- 2 lysdioder
- 2 vridmotstånd
- tillräckligt många sladdar

På datorn: ha koden redo!

Läs slutuppgiften först, för du har 15 minuter på dig.

- Steg 1: Be någon att examinera dig. Den personen får inte hjälpa dig!

Starta en timer och gör följande:

- Steg 2: Bygg upp den sista kretsen från början, ladda upp koden och visa att allt funkar
