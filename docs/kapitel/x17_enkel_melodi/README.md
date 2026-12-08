# Lektion 17: Enkel melodi

I den här lektionen ska vi göra en enkel melodi, nämligen Broder Jakob!
På nederländska heter sången 'Vader Jacob', och bilderna har den nederländska texten.

![Bild](17_vader_jacob.jpg)

> 'Vader Jacob' var en hit 1975 av det holländska bandet H2OR

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 1

Koppla enligt figuren 'Ansluta en högtalare'.

![Bild](17_aansluiten.png)

> Ansluta en högtalare

Ladda upp den här koden till din Arduino:

```c++
const int speaker_pin = 8;

void setup()
{
  tone(speaker_pin, 131, 250); // Va
  delay(300);
}

void loop()
{

}
```

Vad hör du?

\pagebreak

## Lektion 17: Enkel melodi: Lösning 1

Du hör den första tonen i Broder Jakob!

I figuren 'Vader Jacobs första ton' ser du den första tonen som en not.
Under noten står texten, och under den tonhöjden i Hertz.

![Bild](17_va.png)

> Vader Jacobs första ton

![Smiley med solglasögon](EmojiSunglasses.png) | 131 Hertz är tonhöjden för tonen C.
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`tone(..., 131, ...);`| (sjunger) do!

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 2

Den första tonen i Broder Jakob har en tonhöjd på 131 Hertz.
Den andra tonen i Broder Jakob har en tonhöjd på 147 Hertz.
Programmera de två första tonerna i Broder Jakob.

![De två första tonerna i Vader Jacob](17_vader.png)

> De två första tonerna i Vader Jacob

![Nej, låten handlar inte om honom](17_darth-vader.jpg)

> Nej, låten handlar inte om honom

\pagebreak

## Lektion 17: Enkel melodi: Lösning 2

```c++
const int speaker_pin = 8;

void setup()
{
  tone(speaker_pin, 131, 250); // Va
  delay(300);
  tone(speaker_pin, 147, 250); // der
  delay(300);
}

void loop()
{

}
```

![Smiley med solglasögon](EmojiSunglasses.png) | 147 Hertz är tonhöjden för tonen D.
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`tone(..., 147, ...);`| (sjunger) re!

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 3

Den tredje tonen i Broder Jakob har en tonhöjd på 165 Hertz.
Programmera de tre första tonerna i Broder Jakob.

![De tre första tonerna i Vader Jacob](17_vader_ja.png)

> De tre första tonerna i Vader Jacob

![En riktig Groninger avslutar de flesta meningar med 'ja'](17_kim_feenstra.jpg)

> En riktig Groninger avslutar de flesta meningar med 'ja'

\pagebreak

## Lektion 17: Enkel melodi: Lösning 3

```c++
const int speaker_pin = 8;

void setup()
{
  tone(speaker_pin, 131, 250); // Va
  delay(300);
  tone(speaker_pin, 147, 250); // der
  delay(300);
  tone(speaker_pin, 165, 250); // Ja
  delay(300);
}

void loop()
{

}
```

![Smiley med solglasögon](EmojiSunglasses.png) | 165 Hertz är tonhöjden för tonen E.
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`tone(..., 165, ...);`| (sjunger) mi!

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 4

Den fjärde tonen i Broder Jakob har samma tonhöjd som den första.
Programmera den fjärde tonen i Broder Jakob.

![De första fyra tonerna i Vader Jacob](17_vader_jacob.png)

> De första fyra tonerna i Vader Jacob

![Jacob Black kan förvandlas till en varg](17_jacob_black.jpg)

> Jacob Black kan förvandlas till en varg

\pagebreak

## Lektion 17: Enkel melodi: Lösning 4

```c++
const int speaker_pin = 8;

void setup()
{
  tone(speaker_pin, 131, 250); // Va
  delay(300);
  tone(speaker_pin, 147, 250); // der
  delay(300);
  tone(speaker_pin, 165, 250); // Ja
  delay(300);
  tone(speaker_pin, 131, 250); // cob
  delay(300);
}

void loop()
{

}
```

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`tone(..., 147, ...);`| (sjunger) re!

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 5

Den femte, sjätte, sjunde och åttonde tonen är desamma som de fyra första. Programmera det.

![De första åtta tonerna i Vader Jacob](17_vader_jacob_2x.png)

> De första åtta tonerna i Vader Jacob

![Tvillingar är ett slags återkommande ensamvargar](17_twins.jpeg)

> Tvillingar är ett slags återkommande ensamvargar

\pagebreak

## Lektion 17: Enkel melodi: Lösning 5

```c++
const int speaker_pin = 8;

void setup()
{
  tone(speaker_pin, 131, 250); // Va
  delay(300);
  tone(speaker_pin, 147, 250); // der
  delay(300);
  tone(speaker_pin, 165, 250); // Ja
  delay(300);
  tone(speaker_pin, 131, 250); // cob
  delay(300);
  tone(speaker_pin, 131, 250); // Va
  delay(300);
  tone(speaker_pin, 147, 250); // der
  delay(300);
  tone(speaker_pin, 165, 250); // Ja
  delay(300);
  tone(speaker_pin, 131, 250); // cob
  delay(300);
}

void loop()
{

}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Du kan också lägga upprepningen i en `for`-loop!
:-------------:|:----------------------------------------:

![Dator](EmojiComputer.png) | ![Smiley](EmojiSmiley.png)
:-------------:|:----------------------------------------:
`for (int i = 0; i < 2; ++i) { ... }`| 'Gör det som står inom måsvingarna två gånger'

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 6

Nu kommer 'Sover du?' två gånger. 'So-' har samma tonhöjd som 'Ja-', 'ver' är 175 Hertz och 'du' är 196 Hertz.
Hittills har alla toner varat i 250 millisekunder.
Den tredje tonen, 'du', ska vara i 500 millisekunder.

![Sover du?](17_slaapt_gij_nog_2x.png)

> Sover du?

![Vissa människor har blivit mycket kända för att sova](17_sleeping_beauty.jpg)

> Vissa människor har blivit mycket kända för att sova

\pagebreak

## Lektion 17: Enkel melodi: Lösning 6

Koden innehåller nu `//...`. Det betyder att den gamla koden ska finnas kvar.

```c++
const int speaker_pin = 8;

void setup()
{
  //...
  tone(speaker_pin, 165, 250); // Slaapt
  delay(300);
  tone(speaker_pin, 175, 250); // gij
  delay(300);
  tone(speaker_pin, 196, 500); // nog
  delay(500);
  tone(speaker_pin, 165, 250); // Slaapt
  delay(300);
  tone(speaker_pin, 175, 250); // gij
  delay(300);
  tone(speaker_pin, 196, 500); // nog
  delay(500);
}

void loop()
{

}
```

![Smiley med solglasögon](EmojiSunglasses.png) | Du kan också lägga upprepningen i en `for`-loop!
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 17: Enkel melodi: Uppgift 7

Nu kommer 'Hör du inte klockan?' två gånger.
Tonerna visas i figuren 'Hör du inte klockan?'.
Tonerna som sitter ihop ('Hör du inte') är 125 millisekunder långa var.

![Hör du inte klockan?](17_alle_klokken_2x.png)

> Hör du inte klockan?

![Du kan också bli berömd genom att ringa klockor](17_klokkenluider.png)

> Du kan också bli berömd genom att ringa klockor

\pagebreak

## Lektion 17: Enkel melodi: Lösning 7

```c++
const int speaker_pin = 8;

void setup()
{
  //...
  tone(speaker_pin, 131, 125); // Al
  delay(125);
  tone(speaker_pin, 147, 125); // le
  delay(125);
  tone(speaker_pin, 165, 125); // klok
  delay(125);
  tone(speaker_pin, 131, 125); // ken
  delay(125);
  tone(speaker_pin, 131, 250); // lui
  delay(300);
  tone(speaker_pin, 147, 250); // den
  delay(300);
}

void loop()
{

}
```

![Smiley med fluga](EmojiBowtie.png) | (sjunger) Broder Jakob, broder Jakob! (men inte särskilt bra)
:-------------:|:----------------------------------------:

\pagebreak

## Lektion 17: Enkel melodi: Slutuppgift

Gör klart sången Broder Jakob. Se figuren 'Noter till Vader Jacob' för hur de sista tonerna ska vara.

![Noter till Vader Jacob](17_compleet.png)

> Noter till Vader Jacob

![Frekvenser](17_frequenties.png)

> Frekvenser
