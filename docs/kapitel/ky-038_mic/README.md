# KY-038-mikrofon

Under den här lektionen använder vi en KY-038-mikrofon.

![En KY-038-mikrofon](ky-038_microfon.png)

## X.1 Uppgift

Bygg upp den här kretsen:

![X.1. Krets](ky-038_microfon_elkrets.png)

Programmera:

- en `const`-variabel `microfon_stift` med rätt stift
- att läsa av värdet från mikrofonen med `analogRead`
- att skriva ut värdet från mikrofonen till Serial Monitor
- att vänta 100 millisekunder varje `loop`

Kolla i Serial Monitor eller Serial Plotter:

![Klicka på 'Serial Monitor'](serial_monitor_menu_item.png)

> Så här ser Serial Monitor ut

![Klicka på 'Serial Plotter'](serial_plotter_menu_item.png)

> Så här ser Serial Plotter ut

\pagebreak

## X.2. Svar

![X.2 Svar](08_potmeter.png)

```c++
const int microfon_stift = A0;

void setup()
{
  pinMode(microfon_stift, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.println(analogRead(microfon_stift));
  delay(100);
}
```

Nedan ser du ett exempel på hur Serial Monitor ser ut.
Dina värden blir annorlunda:

![X.2. Serial Monitor](serial_monitor_vaerd.png)

Nedan ser du ett exempel på hur Serial Plotter ser ut.
Din graf blir annorlunda:

![X.2. Serial Plotter](serial_plotter_graf.png)

\pagebreak

## X.3 Uppgift: ändra känsligheten

Vi ska ändra känsligheten på KY-038-mikrofonen.

Det finns en skruv på KY-038-mikrofonen.
Hämta en skruvmejsel.
Kör Serial Monitor eller Serial Plotter.
Vrid på skruven tills värdet är ungefär 512.
Nu har mikrofonen en bra känslighet!

## X.4 Uppgift: är det tyst?

Nu ska vi reagera på ljudnivån.

Ändra din kod till följande:

```c++
// ...

void setup()
{
  // ...
}

void loop()
{
  const int vard = analogRead(microfon_stift)
  Serial.print(vard);
  if (vard < 512)
  {
    Serial.println(", saa det aer tyst");
  }
  else
  {
    Serial.println(", saa et aer inte tyst");
  }
  delay(100);
}
```

Ändra talet `512` så att mikrofonen märker om det är tyst eller inte.


## Ansluta en lysdiod

```
const int microfon_stift = A0;
const int led_stift = 13;

void setup()
{
  pinMode(microfon_stift, INPUT);
  pinMode(led_stift, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  const int vard = analogRead(microfon_stift);
  Serial.print(vard);
  if (vard < 512)
  {
    digitalWrite(led_stift, LOW);
  }
  else
  {
    digitalWrite(led_stift, HIGH);
  }
  delay(100);
}
```

## Ansluta lysdioder


```
const int microfon_stift = A0;
const int led_stift_roed = 13;
const int led_stift_groen = 12;

void setup()
{
  pinMode(microfon_stift, INPUT);
  pinMode(led_stift_roed, OUTPUT);
  pinMode(led_stift_groen, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  const int vard = analogRead(microfon_stift);
  Serial.print(vard);
  if (vard < 512)
  {
    digitalWrite(led_stift_groen, LOW);
    digitalWrite(led_stift_roed, LOW);
  }
  else if (vard < 514)
  {
    digitalWrite(led_stift_groen, HIGH);
    digitalWrite(led_stift_roed, LOW);
  }
  else
  {
    digitalWrite(led_stift_groen, HIGH);
    digitalWrite(led_stift_roed, HIGH);
  }
  delay(100);
}
```

## Ansluta en piezo

```
const int microfon_stift = A0;
const int piezo_stift = 11;

void setup()
{
  pinMode(microfon_stift, INPUT);
  pinMode(piezo_stift, OUTPUT);
  Serial.begin(9600);
}

void loop()
{
  const int vard = analogRead(microfon_stift);
  tone(11, vard);
  delay(100);
}
```


## Hela kretsen

![Hela kretsen](stromkrets_allt.png)
