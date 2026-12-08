# Lektion 1: Blink

Under den här lektionen ska vi göra den enklaste kretsen som finns: Blink!

![Smiley med fluga](EmojiBowtie.png) | Vi börjar lätt!
:-------------:|:----------------------------------------:

## 1.1 Blink: Ansluta en Arduino

Anslut en Arduino så här:

![Blink utan lysdiod](1_blink_zonder_led.png)

Anslut en USB-kabel till din Arduino och till din dator.

## 1.2 Blink: Uppgift 1

Koppla in Arduinon.

![Smiley med solglasögon](EmojiSunglasses.png) | Arduino har redan en lampa som du kan programmera.
:-------------:|:----------------------------------------:

\pagebreak

## 1.3 Blink: Starta Arduino IDE

![Smiley med solglasögon](EmojiSunglasses.png) | Vi programmerar Arduino med Arduino IDE
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | 'IDE' uttalas som 'i-d-ee'
:-------------:|:----------------------------------------:

Starta Arduino IDE genom att:

- Klicka på genvägen på skrivbordet
- Tryck på Windows-tangenten (nere till vänster, mellan `Ctrl` och `Alt`). Skriv
   sedan `arduino` (små bokstäver) och tryck på Enter

![Logotyp för Arduino IDE](1_blink_ide_logo.png)

![Windows-tangenten](1_win_tangent.jpg)

\pagebreak

Nu ser du Arduino IDE:

![Arduino IDE](1_blink_ide.png)

![Smiley med solglasögon](EmojiSunglasses.png) | IDE betyder 'Integrated Development Environment', mjukvaran du använder för att programmera.
:-------------:|:----------------------------------------:

\pagebreak

## 1.4 Blink: Vårt första program

Detta är (en version av) koden för `Blink`:

```c++
void setup()
{
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, HIGH);
  delay(1000);
  digitalWrite(13, LOW);
  delay(1000);
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`void setup() { }`|'Kära dator, gör vad som än står inom måsvingarna i början av programmet'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`void loop() { }`|'Kära dator, gör vad som än står inom måsvingarna hela tiden.'

Skriv in koden i Arduino IDE och klicka på 'Upload' ('Ladda upp').

![Här kan du klicka på 'Upload'](1_blink_upload.png)

\pagebreak

## 1.5 Blink: Uppgift 2

Få LED:en att blinka 10 gånger snabbare.

Tips: LED:en är nu på i 1000 millisekunder (1 sekund) och av i 1000 millisekunder (1 sekund).

\pagebreak

## 1.6 Blink: Lösning 2

```c++
void setup()
{
  // ...
}

void loop()
{
  digitalWrite(13, HIGH);
  delay(100);
  digitalWrite(13, LOW);
  delay(100);
}
```

![Smiley med solglasögon](EmojiSunglasses.png)| `// ...` betyder 'koden du redan har där'
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`pinMode(13, OUTPUT);`|'Se till att spänning kan komma ut ur stift 13'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`digitalWrite(13, HIGH);`|'Sätt spänning på stift 13'

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`delay(1000);`|'Vänta 1000 millisekunder'


## 1.7 Blink: Uppgift 3

Få LED:en att blinka så snabbt du kan. Vad ser du?

![Smiley med solglasögon](EmojiSunglasses.png) | Det blir antagligen något du inte förväntade dig!
:-------------:|:----------------------------------------:

\pagebreak

## 1.8 Blink: Lösning 3

Det finns flera lösningar, det här är en:

```c++
void setup()
{
  // ...
}

void loop()
{
  digitalWrite(13, HIGH);
  delay(1);
  digitalWrite(13, LOW);
  delay(1);
}
```

Du kommer inte längre att se lampan blinka.

![Smiley med solglasögon](EmojiSunglasses.png) | Du kommer inte längre att se lampan blinka!
:-------------:|:----------------------------------------:

\pagebreak

![Smiley med fluga](EmojiBowtie.png) | Ljuset blinkar, men våra ögon kan inte uppfatta det tillräckligt snabbt för att se det.
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`digitalWrite(13, LOW);`|'Ingen spänning på stift 13'

![Smiley med fluga](EmojiBowtie.png) | Också bra: `delay(0);` eller ta bort raderna med `delay` helt.
:-------------:|:----------------------------------------:

\pagebreak

## 1.9 Blink: Anslut en LED

Nu är det dags att bygga kretsen till Blink:

![Blink](1_blink.png)

- Koppla ur USB-kabeln från datorn, så att Arduinon inte längre har ström
- Montera Blink-kretsen enligt bilden
- Sätt tillbaka USB-kabeln i datorn
- Om allt är bra kommer nu den röda LED:en att blinka tillsammans med LED:en på Arduinon.

![Smiley med fluga](EmojiBowtie.png) | Om LED:en inte lyser, vänd på den
:-------------:|:----------------------------------------:

\pagebreak

## 1.10 Blink: Uppgift 4

Anslut nu din LED till stift 12.

![Smiley med solglasögon](EmojiSunglasses.png) | Det är en bra idé att använda stift 12 eller stift 13
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | Använd inte stift 0 och 1, eftersom de är speciella
:-------------:|:----------------------------------------:

\pagebreak

## 1.11 Blink: Lösning 4

![Blinka med LED på stift 12](1_blink_paa_12.png)

\pagebreak

## 1.12 Blink: Uppgift 5

Se nu till att LED:en på stift 12 börjar blinka dubbelt så fort.

![Smiley med solglasögon](EmojiSunglasses.png) | LED är en förkortning av 'Light Emitting Diode'
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | Bra sagt! Bättre sent än aldrig!
:-------------:|:----------------------------------------:

![Smiley med fluga](EmojiBowtie.png) | LED betyder på svenska: 'ljusemitterande diod', alltså lysdiod
:-------------:|:----------------------------------------:

\pagebreak

## 1.13 Blink: Lösning 5

```c++
void setup()
{
  pinMode(12, OUTPUT);
}

void loop()
{
  digitalWrite(12, HIGH);
  delay(100);
  digitalWrite(12, LOW);
  delay(100);
}
```

## 1.14 Blink: Slutuppgift

Anslut LED:en till stift 11 och få den att blinka 2 gånger per sekund.

![Smiley med solglasögon](EmojiSunglasses.png) | Lyckades det? Visa det för en vuxen och få en underskrift!
:-------------:|:----------------------------------------:

