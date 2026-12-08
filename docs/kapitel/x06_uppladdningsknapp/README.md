# Lektion 6: Laddningsknapp

I den här lektionen ska vi använda en knapp,
lysdioder och en funktion som returnerar ett värde.

## 6.1 Laddningsknapp: uppgift 1

- Du behöver inte ansluta någonting!
- Ladda upp den här koden:

```c++
const int vantetid = 1000;

void setup()
{
  Serial.begin(9600);
}

void loop()
{
  Serial.println("Hej");
  delay(vantetid);
}
```

- Efter uppladdningen klickar du på "Serial Monitor"

![Klicka på 'Serial Monitor'](6_serial_monitor.png)

Vad ser du?

\pagebreak

## 6.2 Laddningsknapp: Lösning 1

Du ser Arduinon säga "Hej"!

![Bild](6_serial_monitor_output.png)

## 6.3 Laddningsknapp: `vanta_lite` och `visar_knapp_varde`, uppgift

- Skriv en funktion `vanta_lite`: i den här funktionen väntar Arduinon
   `vantetid` millisekunder
- Skriv en funktion `visar_knapp_varde`: i den här funktionen säger
   Arduinon (fortfarande) "Hej"
- Använd `visar_knapp_varde` och sedan `vanta_lite` i `loop`

\pagebreak

## 6.4 Laddningsknapp: `vanta_lite` och `visar_knapp_varde`, lösning

```c++
// ...

void setup()
{
  // ...
}

void visar_knapp_varde()
{
  Serial.println("Hej");
}


void vanta_lite()
{
  delay(vantetid);
}

void loop()
{
  visar_knapp_varde();
  vanta_lite();
}
```

\pagebreak

## 6.5 Laddningsknapp: Knapp, Uppgift

- Anslut en knapp till stift 2
- Skapa en variabel `knapp_stift`
- Ange i `setup` med `pinMode` att `knapp_stift` är en `INPUT`
- Ersätt `visar_knapp_varde` med den här koden:

```c++
void visar_knapp_varde()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    Serial.println("Knappen ar nedtryckt");
  }
}
```

\pagebreak

## 6.6 Laddningsknapp: Knapp, lösning

![6.6 Laddningsknapp: knapp, lösning](6_6.png)

\pagebreak

```c++
// ...
const int knapp_stift = 2;

void setup()
{
  // ...
  pinMode(knapp_stift, INPUT);
}

void setup()
{
  // ...
}

void visar_knapp_varde()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    Serial.println("Knappen ar nedtryckt");
  }
}

void loop()
{
  // ...
}
```

\pagebreak

## 6.7 Laddningsknapp: släpp knappen, uppgift

- Om knappen inte är nedtryckt i `visar_knapp_varde`, låt
   Arduinon säga "Knappen ar inte nedtryckt"
- Ändra `vantetid` till 100 millisekunder

\pagebreak

## 6.8 Laddningsknapp: släpp knappen, lösning

```c++
const int vantetid = 100;
// ... [variabel knapp_stift]

// ...

void visar_knapp_varde()
{
  if (/* knappen är nedtryckt */)
  {
    // ... [säger att knappen är nedtryckt]
  }
  else
  {
    Serial.println("Knappen ar inte nedtryckt");
  }
}
```

\pagebreak

## 6.9 Laddningsknapp: `lastning`, uppgift

- Skapa en variabel `lastning`. Det är ett heltal som kan ändras,
   med startvärdet noll
- Skapa en ny funktion, `visar_lastning`. I den här funktionen
   skickas värdet på `lastning` till den seriella monitorn.
   Du programmerar det med:

```
Serial.println(lastning);
```

- Använd `visar_knapp_varde`, sedan `visar_lastning` och sedan `vanta_lite` i `loop`

\pagebreak

## 6.10 Laddningsknapp: `lastning`, lösning

```c++
// ...
int lastning = 0;

void visar_lastning()
{
  Serial.println(lastning);
}

void loop()
{
  // ...
  visar_lastning();
  // ...
}
```

\pagebreak

## 6.11 Laddningsknapp: `reagera_pa_knappen`, uppgift

- Skapa en ny funktion, `reagera_pa_knappen`.
   I `reagera_pa_knappen`: om knappen trycks ned,
   ökar `lastning` med 1. Du programmerar det med:

```
lastning = lastning + 1;
```

- Använd `reagera_pa_knappen` mellan `visar_knapp_varde` och `visar_lastning`
   i `loop`

\pagebreak

## 6.12 Laddningsknapp: `reagera_pa_knappen`, lösning

```c++
void reagera_pa_knappen()
{
  if (digitalRead(knapp_stift) == HIGH)
  {
    lastning = lastning + 1;
  }
}

void loop()
{
  // ...
  reagera_pa_knappen();
  // ...
}
```

\pagebreak

## 6.13: Slutuppgift

- I `reagera_pa_knappen`: om knappen släpps blir `lastning` noll igen
- Anslut en LED till stift 13
- LED:en tänds bara när `lastning` är större än tio. Använd den här `if`-satsen:

```c++
if (lastning > 10)
{
  // ...
}
```

