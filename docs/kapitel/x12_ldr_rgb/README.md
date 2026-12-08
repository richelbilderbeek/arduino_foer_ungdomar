# 12. LDR

## 12.1 Anslut bara en Arduino

Först ansluter vi bara en Arduino:

![Bild](12_ldr_rgb_ingenting.png)

Jag tror att det här borde fungera :-)

## 12.2 Kod: Serial Monitor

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

![Solglasögon](EmojiBowtie.png) | Har du glömt vad det här är? Gå till lektion 4 'FSR'
:-------------:|:----------------------------------------:

### 12.3 Uppgifter 1

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Kan du ändra texten till 'Hej Richel' (eller ditt eget namn)?
 3. Ändra `Serial.println` till `Serial.print`. Vad ser du?
 4. Ändra texten `Serial.begin(9600)` till `Serial.begin(4800)`. Vad ser du? Varför?

\pagebreak

### 12.4 Lösningar 1

 1. Den seriella monitorn visar en extra rad varje sekund, med texten "Hej"
 2. Ändra raden `Serial.println("Hello");` till `Serial.println("Hello Ledge");`
 3. Orden kommer efter varandra på samma rad, i stället för en per rad
 4. Nu visar den seriella monitorn oläsbar text. Det beror på att Arduinon skickar texten långsammare
      till din dator (4800) än din dator läser texten (9600)

## 12.5 Anslut en LDR utan LED

![Smiley med solglasögon](EmojiSunglasses.png) | LDR betyder 'Light Dependent Resistor'
:-------------:|:----------------------------------------:

Först ansluter vi bara en LDR:

![Flödesschema](12_ldr_rgb_ldr.png)

\pagebreak

### 12.6 Kod: läs av LDR:en med den seriella monitorn

Med den här koden mäter vi LDR:ens värde:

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

![Solglasögon](EmojiBowtie.png) | Har du glömt vad det här är? Gå till lektion 4 'FSR'
:-------------:|:----------------------------------------:

### 12.7 Uppgifter 2

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Håll fingret över LDR:en medan du tittar på den seriella monitorn. Vad ser du?
 3. Ändra `Serial.println` till `Serial.print`. Vad ser du?
 4. Ändra texten `Serial.begin(9600)` till `Serial.begin(4800)`. Vad ser du? Varför?
 5. Ta bort sladden till `A0`. Ja, ta bort sladden mellan `A0` och LDR:en.
      Titta på den seriella monitorn. Vad ser du?

\pagebreak

### 12.8 Lösningar 2

 1. Du ser ett tal från noll till 1023, beroende på LDR:ens värde
 2. Talen ändras
 3. Alla tal kommer efter varandra på samma rad
 4. Nu visar den seriella monitorn oläsbar text. Det beror på att Arduinon skickar texten långsammare
    till din dator (4800) än din dator läser texten (9600)
 5. Nu ser du att talet ändras slumpmässigt. Det kallas en flytande ingång

![Solglasögon](EmojiBowtie.png) | Har du en flytande ingång? Då har man ofta kopplat något fel
:-------------:|:----------------------------------------:

## 12.9 Anslut en LDR med LED

![Smiley med solglasögon](EmojiSunglasses.png) | 'Light Dependent Resistor' betyder 'ljusberoende motstånd'
:-------------:|:----------------------------------------:

Nu ansluter vi även en LED:

![Flödesschema](12_ldr_rgb_med_led.png)

\pagebreak

### 12.10 Reagera på LDR:en

Nu ska vi få lysdioden att reagera på LDR:en:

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

![Solglasögon](EmojiBowtie.png) | Har du glömt vad det här är? Gå till lektion 4 'FSR'
:-------------:|:----------------------------------------:

### 12.11 Uppgift 3

 1. Vad händer om du ökar `512`? Vad händer om du sänker `512`?
 2. Se till att den seriella monitorn också mäter och visar `A0`. Vilket värde mäter LDR:en
    i vanligt ljus?
 3. Se till att den seriella monitorn visar ordet 'ON' när lysdioden tänds och
    ordet 'OFF' när lysdioden är släckt

\pagebreak

### 12.12 Lösningar 3

 1. Om `512` ändras till ett för högt tal kommer lampan alltid att lysa, oavsett hur mycket ljus LDR:en får.
    Om `512` ändras till ett för lågt tal kommer lampan alltid att vara släckt, oavsett hur mycket ljus LDR:en får
 2. Använd koden från föregående uppgift: lägg till `Serial.begin(9600);` i funktionen `setup`
    och `Serial.println(analogRead(A0));` i funktionen `loop`. Värdet du ser
    beror på motståndet, LDR:en och mängden ljus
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

### 12.13 Uppgift 4

Anslut en extra LED. När LDR:en är i vanligt ljus ska ingen lysdiod lysa. Om du gör det lite mörkare över LDR:en med handen ska en lysdiod tändas.
Om du gör det helt mörkt ska två tändas.

![Smiley med fluga](EmojiBowtie.png) | Tips: använd två `if`-satser
:-------------:|:----------------------------------------:

\pagebreak

### 12.14 Lösning 4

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

\pagebreak

## 12.15 Slutuppgift

- Anslut tre lysdioder: en röd, gul och grön
- När LDR:en är i ljus ska ingen lysdiod lysa.
- Om du skuggar LDR:en lite ska den gröna lysdioden lysa
- Om du skuggar LDR:en mer ska den gröna och den gula lysdioden lysa
- Om du gör det helt mörkt över LDR:en ska alla lysdioder lysa

![Slutuppgift med LDR](12_ldr_rgb_slutuppgift.png)

![Smiley med fluga](EmojiBowtie.png) | Tips: använd `if` tre eller fyra gånger
:-------------:|:----------------------------------------:

