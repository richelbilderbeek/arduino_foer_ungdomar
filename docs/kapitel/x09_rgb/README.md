# 9: RGB

Ibland tänker du "Kan det här göras smartare?".
En `for`-loop är ett sätt att göra något smartare!

## 9.1 Regnbåge

I den här lektionen ska vi programmera en regnbåge!

Så här fungerar en regnbåge:

![Regnbåge](1c_MeerKleurFadeMetFor_regenboog.png)

![Smiley med solglasögon](EmojiSunglasses.png) | Gult ljus är rött och grönt ljus tillsammans.
:-------------:|:----------------------------------------:

\pagebreak

## 9.2 Uppgift 1

Anslut diagrammet nedan:

![Schema](1c_MeerKleurFadeMetFor.png)

Använd den här koden:

```c++
const int stift_rod = 9;
const int stift_gron = 10;
const int stift_bla = 11;

void setup()
{
  pinMode(stift_rod, OUTPUT);
  pinMode(stift_gron, OUTPUT);
  pinMode(stift_bla, OUTPUT);
}

void loop()
{
  digitalWrite(stift_rod, HIGH);
  digitalWrite(stift_gron, HIGH);
  digitalWrite(stift_bla, HIGH);
}
```

Talen efter `stift_red`, `stift_green` och `stift_blue` är fel.
Se till att de blir rätt.
Hur? Koppla loss två sladdar och se vilken färg lysdioden får.

## 9.3 Lösning 1

Ha, det kan du ta reda på själv :-).

\pagebreak

## 9.4 For-loop

Vi börjar med den här koden:

```c++
// ...

void setup()
{
  // ...
}

void loop()
{
  for (int i=0; i<256; ++i)
  {
    analogWrite(stift_rod, i);
    analogWrite(stift_gron, 0);
    analogWrite(stift_bla, 255);
    delay(30);
  }
}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`for (int i=0; i<256; ++i) { }`|'Kära dator, låt ett tal `i` gå från 0 upp till 256 i steg om 1'
`analogWrite(9, 255)`|'Kära dator, slå på stift 9 fullt ut.'
`analogWrite(9, 127)`|'Kära dator, slå på stift 9 till hälften.'
`analogWrite(9, 0)`|'Kära dator, stäng av stift 9.'
`analogWrite(9, i)`|'Kära dator, låt stift 9 gradvis gå på (måste ligga inom for-loopen ovan).'

![Smiley med solglasögon](EmojiSunglasses.png) | Räkna upp till tre: '1, 2'. Räkna till och med tre: '1, 2, 3'
:-------------:|:----------------------------------------:

\pagebreak

## 9.5 Uppgift 2

![Första delen av regnbågen](1c_MeerKleurFadeMetFor_regenboog_1.png)

Titta på den första delen av regnbågen, figur 'Första delen av regnbågen'.
Den röda linjen ligger på 255, den gröna linjen går långsamt
från 0 till 255 och den blå linjen är noll.

Justera koden så att ljuset går från rött till gult (rött och grönt).

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`for (int i=0; i<256; ++i) { }`|'Kära dator, låt ett tal `i` gå från 0 upp till 256 i steg om 1'
`analogWrite(9, 255)`|'Kära dator, slå på stift 9 fullt ut.'
`analogWrite(9, 0)`|'Kära dator, stäng av stift 9.'
`analogWrite(9, i)`|'Kära dator, låt stift 9 gradvis gå på (måste ligga inom for-loopen ovan).'

\pagebreak

## 9.6 Lösning 2

```c++
// ...

void setup()
{
  // ...
}

void loop()
{
  for (int i=0; i<256; ++i)
  {
    analogWrite(stift_rod, 255);
    analogWrite(stift_gron, i);
    analogWrite(stift_bla, 0);
    delay(30);
  }
}
```

\pagebreak

## 9.7 Uppgift 3

![Andra delen av regnbågen](1c_MeerKleurFadeMetFor_regenboog_2.png)

Titta på den andra delen av regnbågen, figur "Andra delen av regnbågen".
Den röda linjen går från 255 till 0, den gröna linjen ligger på 255
och den blå linjen är noll.

Justera koden så att ljuset går från gult (rött och grönt) till grönt.

Tips: lägg till den här koden:

```c++
  for (int i=0; i<256; ++i)
  {
    analogWrite(stift_rod, 255 - i);
    analogWrite(stift_gron, 255);
    analogWrite(stift_bla, 0);
    delay(30);
  }
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`for (int i=0; i<256; ++i) { }`|'Kära dator, låt ett tal `i` gå från 0 upp till 256 i steg om 1'
`analogWrite(9, 255)`|'Kära dator, slå på stift 9 fullt ut.'
`analogWrite(9, 0)`|'Kära dator, stäng av stift 9.'
`analogWrite(9, 255 - i)`|'Kära dator, låt stift 9 gradvis gå av (måste ligga inom for-loopen ovan).'

\pagebreak

## 9.8 Lösning 3

```c++
// ...

void setup()
{
  // ...
}

void loop()
{
  // ...
  for (int i=0; i<256; ++i)
  {
    analogWrite(stift_rod, 255 - i);
    analogWrite(stift_gron, 255);
    analogWrite(stift_bla, 0);
    delay(30);
  }
}
```

## 9.9 Slutuppgift

Avsluta nu regnbågen.

![Regnbåge](1c_MeerKleurFadeMetFor_regenboog.png)
