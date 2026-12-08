# Lektion 9: Användning av en knapp

Under den här lektionen ska vi ansluta knappar till en Arduino!

## 9.1: Krets 1

Bygg upp den här kretsen:

![Krets 9.1](anvaendning_av_en_knapp_1.png)

Vilka lysdioder borde alltid lysa? Gör knapparna något?

\pagebreak

### 9.1. Svar

Lysdioden till vänster ska alltid lysa.
Lysdioderna till höger ska lysa om du trycker på knappen de är anslutna till.

Om inte, fråga om hjälp!

## 9.2: Krets 2

Bygg upp den här kretsen:

![Krets 9.2](anvaendning_av_en_knapp_2.png)

Vilka lysdioder borde alltid lysa? Gör knapparna något?

\pagebreak

### 9.2. Svar

Lysdioden till vänster kanske lyser, kanske inte: det beror på programmet på Arduinon.

Lysdioderna till höger ska lysa om du trycker på knappen de är anslutna till.

Om inte, fråga om hjälp!

## 9.3: Kod 1

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  if (digitalRead(A0)) {
    digitalWrite(13, HIGH);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.3. Svar

I början lyser lysdioden inte.
Om du trycker på vänsterknappen tänds lysdioden för evigt.
Högerknappen gör ingenting.

## 9.4: Kod 2

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  if (digitalRead(A1)) {
    digitalWrite(13, HIGH);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.4. Svar

I början lyser lysdioden inte.
Om du trycker på högerknappen tänds lysdioden för evigt.
Vänsterknappen gör ingenting.

## 9.5: Kod 3

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
  digitalWrite(13, HIGH);
}

void loop()
{
  if (digitalRead(A0)) {
    digitalWrite(13, LOW);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.5. Svar

I början lyser lysdioden.
Om du trycker på vänsterknappen slocknar lysdioden för evigt.
Högerknappen gör ingenting.

## 9.6. Kod 4

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  if (digitalRead(A0)) {
    digitalWrite(13, LOW);
  }
  if (digitalRead(A1)) {
    digitalWrite(13, HIGH);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.6. Svar

I början lyser lysdioden inte.
Om du trycker på vänsterknappen slocknar lysdioden för evigt.
Om du trycker på högerknappen tänds lysdioden för evigt.

## 9.7. Kod 5

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, LOW);
  if (digitalRead(A0)) {
    digitalWrite(13, HIGH);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.7. Svar

I början lyser lysdioden inte.
Om du trycker på vänsterknappen lyser lysdioden så länge du håller knappen intryckt.
Högerknappen gör ingenting.

## 9.8. Kod 6

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, LOW);
  if (digitalRead(A0)) {
    if (digitalRead(A1)) {
      digitalWrite(13, HIGH);
    }
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.8. Svar

I början lyser lysdioden inte.
Om du trycker på båda knapparna lyser lysdioden så länge du håller båda intryckta.

## 9.9. Kod 7

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, LOW);
  if (digitalRead(A0)) {
    digitalWrite(13, HIGH);
  }
  if (digitalRead(A1)) {
    digitalWrite(13, HIGH);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.9. Svar

I början lyser lysdioden inte.
Om du trycker på någon av knapparna
lyser lysdioden så länge du håller någon av dem intryckt.

## 9.10. Kod 8

Ladda upp den här koden:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(A1, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, HIGH);
  if (digitalRead(A0)) {
    digitalWrite(13, LOW);
  }
  if (digitalRead(A1)) {
    digitalWrite(13, LOW);
  }
}
```

Vad gissar du att koden gör? Vad händer? Varför?

\pagebreak

### 9.10. Svar

I början lyser lysdioden.
Om du trycker på någon av knapparna
är lysdioden släckt så länge du håller någon av dem intryckt.

## 9.11: Slutuppgift

Hämta:

- 1 dator
- 1 Arduino
- 1 USB-sladd
- 1 kopplingsdäck
- 3 motstånd på 1 000 Ohm
- 3 lysdioder
- tillräckligt många sladdar

På datorn: ha koden redo!

Läs slutuppgiften först, för du har bara 15 minuter på dig.

- Steg 1: Be någon att examinera dig. Den personen får inte hjälpa dig!

Starta en timer och gör följande:

- Steg 2: Bygg upp krets 2 från början

- Steg 3: Fråga examinatorn hur lysdioden ska reagera och programmera det.
  Examinatorn får välja ett av de här alternativen:

    - I början lyser lysdioden inte. Om du trycker på vänsterknappen
      tänds lysdioden för evigt. Om du trycker på högerknappen
      slocknar lysdioden för evigt.
    - I början lyser lysdioden inte. Om du trycker på båda knapparna
      lyser lysdioden så länge du håller båda intryckt.
    - I början lyser lysdioden. Om du trycker på någon av knapparna
      är lysdioden släckt så länge du håller någon av dem intryckt.
    - I början lyser lysdioden inte. Om du trycker på någon av knapparna
      lyser lysdioden så länge du håller någon av dem intryckt.
