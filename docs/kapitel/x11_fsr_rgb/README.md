# 4. FSR

## Seriell monitor

![Smiley med solglasögon](EmojiSunglasses.png) | Seriell monitor: platsen där du kan få Arduinon att prata via en seriell port
:-------------:|:----------------------------------------:

Den seriella monitorn låter oss få Arduinon att prata.
Eller mer exakt: Arduinon skickar text till den seriella monitorn.
Den seriella monitorn visar den texten på din dator.

### Anslut bara en Arduino

Först ansluter vi bara en Arduino:

![Bild](11_fsr_rbg_ingenting.png)

Jag tror att det här borde fungera :-)

![Smiley med solglasögon](EmojiSunglasses.png) | Den seriella monitorn går via USB-kabeln mellan Arduinon och datorn
:-------------:|:----------------------------------------:

\pagebreak

### Kod: Serial Monitor

```c++
void setup()
{
  Serial.begin(9600);
}

void loop()
{
  Serial.println("Hallo");
  delay(1000);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`Serial.begin(9600);`     |'Kära dator, låt Arduinon prata med 9600 bitar per sekund'
`Serial.print("Hej");`    |'Kära dator, låt Arduinon säga ordet 'Hej''
`Serial.println("Hej");`  |'Kära dator, låt Arduinon säga ordet 'Hej' och börja på en ny rad'

### Uppgifter 1

![Den seriella monitorn är här](11_fsr_rbg_seriel_monitor.png)

![Den seriella monitorn med siffror](11_fsr_rbg_serial_monitor_med_siffor.png)

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Kan du ändra texten till 'Hej Richel' (eller ditt eget namn)?
 3. Ändra `Serial.println` till `Serial.print`. Vad ser du?
 4. Ändra texten `Serial.begin(9600)` till `Serial.begin(4800)`. Vad ser du? Varför?

\pagebreak

### Svar 1

 1. Den seriella monitorn visar en extra rad varje sekund, med texten "Hej"
 2. Ändra raden `Serial.println("Hello");` till `Serial.println("Hello Ledge");`
 3. Orden kommer efter varandra på samma rad, i stället för en per rad
 4. Nu visar den seriella monitorn oläsbar text. Det beror på att Arduinon skickar texten långsammare
      till din dator (4800) än din dator läser texten (9600)

\pagebreak

## Anslut en FSR utan LED

![Smiley med solglasögon](EmojiSunglasses.png) | FSR betyder 'Force Sensitive Resistor'
:-------------:|:----------------------------------------:

Först ansluter vi bara en FSR:

![Flödesschema](11_fsr_rbg_fsr_svenska.png)

![Smiley med fluga](EmojiBowtie.png) | Om det inte finns någon FSR kan du använda en LDR
:-------------:|:----------------------------------------:

\pagebreak

## Kod: läs av FSR:en med den seriella monitorn

Med den här koden mäter vi FSR:ens värde:

```c++
void setup()
{
  pinMode(A0, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A0));
  delay(100);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:------------------------------:|:----------------------------------------:
`Serial.println(analogRead(A0))`|'Kära dator, visa värdet på stiftet `A0` i den seriella monitorn'

## Uppgifter 2

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Tryck på FSR:en med fingrarna (eller, med en LDR: håll fingret över LDR:en)
    medan du tittar på den seriella monitorn. Vad ser du?
 3. Ändra `Serial.println` till `Serial.print`. Vad ser du?
 4. Ändra texten `Serial.begin(9600)` till `Serial.begin(4800)`. Vad ser du? Varför?
 5. Ta bort sladden till `A0`. Ja, ta bort sladden mellan `A0` och LDR:en.
    Titta på den seriella monitorn. Vad ser du?

![Smiley med solglasögon](EmojiSunglasses.png) | Motståndet mellan A0 och GND kallas ett 'Pull Down'-motstånd
:-------------:|:----------------------------------------:


\pagebreak

## Lösningar 2

 1. Du ser ett tal från noll till 1023, beroende på FSR:ens värde
 2. Talen ändras
 3. Alla tal kommer efter varandra på samma rad
 4. Nu visar den seriella monitorn oläsbar text. Det beror på att Arduinon skickar texten långsammare
    till din dator (4800) än din dator läser texten (9600)
 5. Nu ser du att talet ändras slumpmässigt. Det kallas en flytande ingång

![Smiley med solglasögon](EmojiSunglasses.png) | Ett 'Pull Down'-motstånd förhindrar en flytande ingång
:-------------:|:----------------------------------------:

## Anslut en FSR med LED, på/av

![Smiley med solglasögon](EmojiSunglasses.png) | 'Force Sensitive Resistor' betyder 'kraftkänsligt motstånd'
:-------------:|:----------------------------------------:

Nu ansluter vi även en LED:

![Flödesschema](11_fsr_rbg_med_led.png)

\pagebreak

### Reagera på FSR:en, på/av

Nu ska vi få lysdioden att reagera på FSR:en:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(13, OUTPUT);
}

void loop()
{
  if (analogRead(A0) < 512)
  {
    digitalWrite(13, HIGH);
  }
  else
  {
    digitalWrite(13, LOW);
  }
  delay(100);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`if (analogRead(A0) < 512) {}`|'Kära dator, om A0 läser mindre än 2,5 volt, gör det som står inom måsvingarna.'

### Uppgifter 3

 1. Vad händer om du ökar `512`? Vad händer om du sänker `512`?
 2. Se till att den seriella monitorn också mäter och visar `A0`. Vilket värde mäter FSR:en
    när den är i vila?
 3. Se till att den seriella monitorn visar ordet 'ON' när lysdioden tänds och
    ordet 'OFF' när lysdioden är släckt

\pagebreak

### Lösningar 3

 1. Om `512` ändras till ett för högt tal kommer lampan alltid att lysa, oavsett hur hårt/löst du trycker.
    Om `512` ändras till ett för lågt tal kommer lampan alltid att vara släckt, oavsett hur hårt/löst du trycker
 2. Använd koden från föregående uppgift: lägg till `Serial.begin(9600);` i funktionen `setup`
    och `Serial.println(analogRead(A0));` i funktionen `loop`. Värdet du ser
    beror på motståndet, FSR:en och situationen
 3. Det kan göras genom att sätta `Serial.println("ON");` i den första delen av `if`-satsen.
    Sätt `Serial.println("OFF");` i den andra delen av `if`-satsen.

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(13, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A0));
  if (analogRead(A0) < 512)
  {
    digitalWrite(13, HIGH);
    Serial.println("AAN");
  }
  else
  {
    digitalWrite(13, LOW);
    Serial.println("UIT");
  }
  delay(100);
}
```

\pagebreak

### Reagera på FSR:en, dimma

Nu ska vi få lysdioden att reagera på FSR:en. Den här gången *dimmas* lysdioden.

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode( 9, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  const int fsr_waarde = analogRead(A0);
  Serial.print("FSR: ");
  Serial.println(fsr_waarde);
  const int led_waarde = map(fsr_waarde, 0, 1023, 0, 255);
  Serial.print("LED: ");
  Serial.println(led_waarde);
  analogWrite(led_waarde, 9);
  delay(100);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`analogWrite( 0, 9)`|'Kära dator, stäng av stift 9'
`analogWrite(128, 9)`|'Kära dator, ställ stift 9 på halvfullt'
`analogWrite(255, 9)`|'Kära dator, slå på stift 9 fullt ut'
`map(analogRead(A0),0,1023,0,255)` |'Kära dator, läs av spänningen på `A0`. Det är ett värde från 0 till 1023. Omvandla det avlästa värdet till ett värde mellan 0 och 255.'

### Uppgifter 4

 1. Lysdioden är på ett annat stift. Titta i koden och anslut lysdioden till rätt stift
 2. Vilka stift kan vi använda för att dimma en lysdiod?

\pagebreak

### Lösningar 4

 1. Lysdioden måste nu kopplas till stift 9
 2. Alla stift med en våg (`~`) före numret. Det är 3, 5, 6, 9, 10 och 11.

### Uppgift 5

Anslut två lysdioder till stift 12 och 13. När FSR:en är i vila ska ingen lysdiod lysa. Om du trycker försiktigt på FSR:en
ska en LED tändas. Om du trycker hårt på FSR:en ska två tändas.

![Smiley med fluga](EmojiBowtie.png) | Tips: använd två `if`-satser
:-------------:|:----------------------------------------:

\pagebreak

### Lösning 5

Talen i `if`-satserna måste vara rätt inställda.

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(12, OUTPUT);
  pinMode(13, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(A0));
  if (analogRead(A0) < 256)
  {
    digitalWrite(13, HIGH);
  }
  if (analogRead(A0) < 512)
  {
    digitalWrite(12, HIGH);
  }
  delay(100);
}
```

### Uppgift 6

Du kan också få en LED att reagera på en FSR genom att dimma den

 1. Med vilket kommando gjorde du det nu igen?
 2. Går det med vilket stift som helst? Om inte, med vilka går det och med vilka inte?
 3. Vilket är det högsta värdet som du kan tända en LED med?
 4. Vilket är det högsta värdet som FSR:en kan mäta?
 5. Anta att du vill tända en lysdiod beroende på ett FSR-värde. Hur kan du göra det?
 6. Hur får man koden att göra en division?
 7. Tänd lysdioden beroende på FSR-värdet

\pagebreak

### Lösningar 6

 1. Du kan dimma en lysdiod med `analogWrite`, till exempel `analogWrite(11, 255);`
 2. Du kan bara dimma en lysdiod med PWM-stift. Det är stiften med en våg
   (`~`) bredvid numret. På Arduino Uno är det stift 3, 5, 6, 9, 10 och 11
 3. Med `analogWrite` kan du ge upp till 255, till exempel `analogWrite(11, 255);`
 4. Med `analogRead` kan du mäta upp till 1023
 5. Du läser av ett värde, delar det med fyra (1024 delat med 256 är fyra) och låter lysdioden lysa så starkt
 6. Med snedstrecket, `/`.
 7. Se nedan. Glöm inte att koppla en lysdiod till stift 11

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(11, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  analogWrite(11, analogRead(A0) / 4);
  delay(100);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`analogWrite(11, analogRead(A0) / 4)`|'Kära dator, dimma stift 11 till värdet på stift A0 (delat med fyra)'

\pagebreak

## Slutuppgift

- Anslut fyra lysdioder: en vit, en röd, en gul och en grön
- När FSR:en är i vila ska ingen lysdiod lysa.
- När du trycker lätt på FSR:en tänds den gröna lysdioden
- Om du trycker hårdare på FSR:en tänds den gröna och den gula lysdioden
- När du trycker hårt på FSR:en tänds den gröna, gula och röda lysdioden
- Den vita lysdioden lyser starkare och svagare beroende på FSR:en

Om du inte har en vit LED kan du använda en annan färg.

![Slutuppgift med FSR](11_fsr_rbg_slutuppgift.png)
