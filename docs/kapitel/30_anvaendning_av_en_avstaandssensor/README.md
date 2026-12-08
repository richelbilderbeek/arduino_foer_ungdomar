# Lektion 30: Användning av en avståndssensor

En avståndssensor är en modul som kan känna av om det finns ett föremål
framför den.

Under den här lektionen ska vi koppla en avståndssensor till en Arduino
och använda den på ett smart sätt.

## 30.1. Vad ska kopplas till stift 13?

Anslut en Arduino till en avståndssensor och lysdiod så här:

![30.1. Anslut en Arduino till en avståndssensor och en lysdiod](30_anvaendning_av_en_avstaandssensor.png)

Vi ser att avståndssensorns utgång är kopplad till stift 13.
Vi vet att stift 13 också är kopplat till lysdioden
som är inbyggd i Arduinon.

Varför är det klokt att koppla avståndssensorn till stift 13 (i stället
för den röda lysdioden)?

\pagebreak

### 30.1. Svar

Det är klokt att koppla avståndssensorn till stift 13,
så att vi kan se **mer**: den inbyggda lysdioden visar när
avståndssensorn ger en signal.

Om vi hade kopplat den röda lysdioden till stift 13
skulle vi se när Arduinon skickar en signal till lysdioden.
Att visa när en signal skickas till lysdioden är onödigt,
eftersom lysdioden ju redan lyser själv :-) .

## 30.2. Att ladda upp koden

Ladda upp följande kod:

```c++
int n = 0;

void setup()
{
  pinMode(12, OUTPUT);  
  pinMode(13, INPUT);  
}

void loop()
{
  if (digitalRead(13))
  {
    n = 100;
    digitalWrite(12, HIGH);
  }
  n = n - 1;
  if (n == 0)
  {
    digitalWrite(12, LOW);    
  }
  delay(1);  
}
```

Vad händer?

\pagebreak

### 30.2. Svar

Lysdioden lyser när inget är i närheten
och slocknar när något är nära.

## 30.3. Vad gör saker? Del 1

Leta efter följande rad:

```c++
n = 100;
```

Ändra den till:

```c++
n = 1000;
```

Vad är annorlunda nu?

### 30.3. Svar

Det tar (10 gånger) längre tid för lysdioden att slockna efter
att ett föremål har kommit för nära.

För att vara exakt: efter ändringen tar det
1000 gånger en `delay` på en millisekund - dvs. en sekund! -
för lysdioden att slockna.

## 30.4. Vad gör saker? Del 2

Leta efter följande rad:

```c++
delay(1);  
```

Ändra den till:

```c++
delay(10);  
```

Vad är annorlunda nu?

### 30.4. Svar

Det tar (10 gånger) längre tid för lysdioden att slockna efter
att ett föremål har kommit för nära.

För att vara exakt: efter ändringen tar det
100 gånger en `delay` på 10 millisekunder - dvs. en sekund! -
för lysdioden att slockna.

## 30.5. Slutuppgift

Ändra koden så att det tar fyra sekunder för lysdioden att slockna
efter att ett föremål har kommit för nära.
