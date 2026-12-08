# 10. Potentiometer

Med en potentiometer kan du skicka en spänning till Arduinon.
Du kan använda den till exempel som en volymratt.

![En potentiometer](Potmeter_potmeter.jpg)

I den här lektionen lär du dig:

- Vad en potentiometer är
- Hur man använder en potentiometer

## 10.1 Anslut

Först ansluter vi bara en Arduino:

![Anslut en potentiometer](Potmeter_potmeter.png)

Jag tror att det här borde fungera :-)

## 10.2 Kod: läs av potentiometern med den seriella monitorn

Vi mäter potentiometerns läge med den här koden:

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

Så här gör koden:

- Två saker händer i funktionen `setup`
    - `pinMode(A0, INPUT)`: stiftet `A0` är ett stift som läser, en ingång
    - `Serial.begin(9600)`: den seriella monitorn tar emot 9600 bitar ('nollor och ettor') per sekund
- Två saker händer i funktionen `loop`
    - `Serial.println(analogRead(A0))`: läs av stift `A0` och skriv ut värdet till den seriella monitorn
    - `delay(100)`: vänta hundra millisekunder

## 10.3 Uppgifter

 1. Ladda upp programmet. Klicka på 'Serial Monitor' uppe till höger i Arduino IDE. Vad ser du?
 2. Vrid potentiometern hela vägen åt vänster (moturs). Vilket värde ser du på den seriella monitorn?
 3. Vrid potentiometern hela vägen åt höger (medurs). Vilket värde ser du på den seriella monitorn?

## 10.4 Lösningar

 1. Du ser ett tal från noll till 1023, beroende på potentiometerns läge
 2. Du ser talet noll
 3. Du ser talet 1023

## 10.5 Anslut potentiometern och en LED

Nu ansluter vi även en LED:

![Potentiometer med LED](Potmeter_potmeter_en_led.png)

Obs:

- motståndet till lysdioden är på tusen ohm (brunt-svart-rött-guld)
- lysdioden måste sitta på ett stift med PWM (ett '~')

## Reagera på potentiometern

Nu ska vi få lysdioden att reagera på potentiometern:

```c++
void setup()
{
  pinMode(A0, INPUT);
  pinMode(9, OUTPUT);
}

void loop()
{
  analogWrite(9, analogRead(A0) / 8);
  delay(100);
}
```

Så här gör koden:

- Två saker händer i funktionen `setup`:
    - `pinMode(A0, INPUT)`: stiftet `A0` är ett stift som läser, en ingång
    - `pinMode(9, OUTPUT)`: stift `9` är ett stift där spänning kommer ut, en utgång
- Två saker händer i funktionen `loop`:
    - `analogWrite(9, analogRead(A0) / 8)`: sätt spänningen på stift 9 till
     `analogRead(A0) / 8`. `analogRead(A0) / 8` betyder: läs värdet från A0
     delat med åtta ('/' är ett divisionstecken).
    - `delay(100)`: vänta hundra millisekunder

## 10.6 Uppgifter

- Vad händer om du ändrar talet du delar med?
- Vilket tal är bäst att dela med?

## 10.7 Lösningar

 1. Med ett högre tal når ljuset aldrig full styrka.
    Om talet är lägre än fyra reagerar ljuset konstigt: ljuset blir först starkare,
    sedan släcks det och blir starkare igen osv.
 2. Det bästa talet är fyra. `analogRead` ger som mest 1023, medan `analogWrite`
    kan skriva högst 255. 1023 delat med 4 är 255, med resten 3. Arduinon gör 255 av det.

## 10.8 Slutuppgift

- Anslut fyra lysdioder: en röd, gul, grön och blå
- Om potentiometern är vriden helt till vänster ska ingen lysdiod lysa.
- När potentiometern vrids mer åt höger tänds den gröna lysdioden.
- Om potentiometern vrids ännu mer åt höger tänds den gula lysdioden.
- Om potentiometern vrids ännu mer åt höger tänds den röda lysdioden.
- Den blå lysdioden lyser starkare och starkare ju mer du vrider åt höger.

