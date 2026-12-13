# Lektion 45: Användning av en ESP32

En Arduino Nano ESP32 är en liten Arduino som har ett ESP32-chip.
Det coolaste med en ESP32 är att den kan prata via wifi!

Under den här lektionen ska vi programmera en ESP32
och styra en lampa med en mobiltelefon.

## 45.1. Att installera ESP32-kortet

Arduino IDE känner inte till Nano ESP32 från början.
Vi måste installera den först:

- Starta Arduino IDE
- Klicka på 'Tools' ('Verktyg'), sedan 'Board' ('Kort'),
  sedan 'Boards Manager' ('Korthanteraren')
- Sök efter `Arduino ESP32 Boards`
- Klicka på 'Install' ('Installera') och vänta. Det tar en stund!
- Klicka på 'Tools', sedan 'Board' och välj 'Arduino Nano ESP32'
- Koppla in din Nano ESP32 med USB-kabeln och välj rätt port
  under 'Tools', sedan 'Port'

![Smiley med solglasögon](EmojiSunglasses.png) | Installationen tar lång tid. Perfekt tillfälle att berätta ett dåligt skämt för den som sitter bredvid!
:-------------:|:----------------------------------------:

## 45.2. Den inbyggda lampan

En Nano ESP32 har en inbyggd lysdiod som kan lysa i tre färger:
röd, grön och blå.

Ladda upp följande kod:

```c++
void setup()
{
  pinMode(LED_RED, OUTPUT);
}

void loop()
{
  digitalWrite(LED_RED, LOW);
  delay(1000);
  digitalWrite(LED_RED, HIGH);
  delay(1000);
}
```

Lyser lampan när stiftet är `LOW` eller när stiftet är `HIGH`?

![Smiley med fluga](EmojiBowtie.png) | Tips: lägg ett finger på lampan och räkna sekunderna, eller ändra `delay(1000)` på en av raderna till `delay(3000)`
:-------------:|:----------------------------------------:

\pagebreak

### 45.2. Svar

Lampan lyser när stiftet är `LOW`! Det är tvärtom mot
en Arduino Uno.

Det beror på att lysdiodens långa ben redan är kopplat till 3,3 volt.
Stiftet sitter på 'GND-sidan' av lysdioden.
När stiftet är `LOW` kan elen gå genom lysdioden.

![Smiley med solglasögon](EmojiSunglasses.png) | LOW betyder på och HIGH betyder av. Logiskt, eller hur? :-)
:-------------:|:----------------------------------------:

## 45.3. Vad gör saker?

Ändra alla `LED_RED` i koden till `LED_GREEN` och ladda upp koden igen.

Vad händer?

\pagebreak

### 45.3. Svar

Lampan blinkar grönt i stället för rött.

![Smiley med fluga](EmojiBowtie.png) | På några Nano ESP32 blinkar lampan blått. Det är ett känt fel från fabriken, inte ditt fel!
:-------------:|:----------------------------------------:

## 45.4. Wifi

Ladda upp följande kod:

```c++
#include <WiFi.h>
#include <WebServer.h>

WebServer server(80);

String page =
  "<meta charset='utf-8'>"
  "<meta name='viewport' content='width=device-width'>"
  "<h1>Min ESP32</h1>"
  "<p><a href='/on'><button style='font-size:40px'>Tänd</button></a></p>"
  "<p><a href='/off'><button style='font-size:40px'>Släck</button></a></p>";

void show_page()
{
  server.send(200, "text/html", page);
}

void turn_on()
{
  digitalWrite(LED_RED, LOW);
  show_page();
}

void turn_off()
{
  digitalWrite(LED_RED, HIGH);
  show_page();
}

void setup()
{
  pinMode(LED_RED, OUTPUT);
  digitalWrite(LED_RED, HIGH);
  WiFi.softAP("Min ESP32", "hemligt123");
  server.on("/", show_page);
  server.on("/on", turn_on);
  server.on("/off", turn_off);
  server.begin();
}

void loop()
{
  server.handleClient();
}
```

Nu har din ESP32 gjort ett eget wifi-nätverk!

- Ta en mobiltelefon och gå till wifi-inställningarna
- Anslut till nätverket `Min ESP32` med lösenordet `hemligt123`
- Öppna webbläsaren på mobilen och gå till `192.168.4.1`

![Webbsidan från din ESP32](45_anvaendning_av_en_esp32_phone.png)

Tryck på knapparna. Vad händer?

![Smiley med solglasögon](EmojiSunglasses.png) | Mobilen kanske klagar på att nätverket saknar internet. Det stämmer! Välj att stanna kvar på nätverket ändå.
:-------------:|:----------------------------------------:

\pagebreak

### 45.4. Svar

När du trycker på 'Tänd' lyser den röda lampan på din ESP32.
När du trycker på 'Släck' slocknar den.

Du styr en lampa utan sladd, bara med wifi!

![Smiley med fluga](EmojiBowtie.png) | Vad säger en ESP32 utan wifi? 'Jag känner mig så frånkopplad...'
:-------------:|:----------------------------------------:

## 45.5. Vad gör saker? Del 1

Om alla i rummet har ett nätverk som heter `Min ESP32`,
vet ingen vilket nätverk som är vems!

Leta efter följande rad:

```c++
WiFi.softAP("Min ESP32", "hemligt123");
```

Ändra `Min ESP32` till ett eget namn, t.ex. `Kalles ESP32`,
och ladda upp koden igen.

Vad är annorlunda nu?

\pagebreak

### 45.5. Svar

Ditt wifi-nätverk har nu ditt eget namn.
Nu vet du vilket nätverk som är ditt!

Kom ihåg: anslut mobilen till ditt nya nätverk.

## 45.6. Vad gör saker? Del 2

Leta efter samma rad igen och ändra lösenordet `hemligt123` till `hej`.
Ladda upp koden igen.

Vad händer?

\pagebreak

### 45.6. Svar

Ditt wifi-nätverk syns inte längre!

Ett lösenord för wifi måste ha minst 8 tecken.
`hej` har bara 3 tecken, så ESP32:an vägrar att starta nätverket.

Byt tillbaka till ett lösenord med minst 8 tecken.

![Smiley med solglasögon](EmojiSunglasses.png) | Lösenordet 'hemligt123' är inte så hemligt längre, nu när det står i en bok :-)
:-------------:|:----------------------------------------:

## 45.7. Slutuppgift

Lägg till en tredje knapp som heter 'Blinka'.
När man trycker på den ska lampan blinka fem gånger.

Tips:

- Kopiera en rad med `<button>` och ändra den
- Gör en ny funktion, t.ex. `void blink_five_times()`
- Lägg till en ny rad med `server.on`
