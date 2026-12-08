# 90. Arduino och Processing

I den här lektionen ska vi lära oss hur en Arduino
kan prata med Processing.

Det görs i två steg:

- Arduinon måste prata med din dator
- Processing måste göra något med det som sägs

## 90.1. Få Arduinon att prata

Vi ska få Arduinon att berätta vilket läge
en potentiometer står i.

Så här ansluter du potentiometern:

![Anslut en potentiometer](Potmeter.png)

Det här är kopplingarna:

- `5V`: stiftet på fem volt måste gå till ena sidan av potentiometern
- `GND`: jord måste gå till andra sidan av potentiometern
- `A0`: beroende på potentiometerns läge kommer det att finnas mellan noll och fem volt på `A0`

Det här är koden till din Arduino:

```c++
void setup()
{
  pinMode(A0, INPUT);
  Serial.begin(9600);
}

void loop()
{
  Serial.write(analogRead(A0) / 4);
  delay(10);
}
```

Att säga 'prata med datorn' är inte längre exakt nog.
Det är bättre att säga att Arduinon skickar tecken via
den seriella kabeln (i det här fallet: via din USB-kabel).

Så här gör koden:

- `void setup() {}`: funktionen `setup` körs en gång vid start. Det som händer står inom måsvingarna
- `Serial.begin(9600)`: Arduinon skickar 9600 bitar per sekund genom den seriella kabeln
- `void loop() {}`: funktionen `loop` körs hela tiden efter start. Det som händer står inom måsvingarna
- `Serial.write(analogRead(A0) / 4)`: vi delar upp det i delar:
    - `Serial.write()`: skicka ett tecken till den seriella kabeln
    - `analogRead(A0)`: mät spänningen på stift `A0`. En spänning på 5 volt blir talet `1023`
    - `analogRead(A0) / 4`: mät spänningen på stift `A0` och dela den med fyra. En spänning på 5 volt blir talet `255`, vilket är ett praktiskt tal att använda i Processing
    - `Serial.write(analogRead(A0) / 4)`: mät spänningen på stift `A0`, dela den med fyra och skicka talet genom den seriella kabeln
- `delay(10)`: vänta tio millisekunder

## 90.2. Uppgifter

- Koppla kretsen som på bilden
- Ladda upp koden till din Arduino
- Kör koden och klicka på knappen `Serial Monitor` längst upp till höger. Vad ser du? Se till att Arduinon skickar initialen i ditt förnamn
- Om du inte ser något, kontrollera att talet längst ner till höger i den seriella monitorn är inställt på `9600`!

## 90.3. Få Processing att lyssna

Om du inte har Processing ännu kan du ladda ner det [här!](https://processing.org/download)

Det här är koden till Processing:

```processing
import processing.serial.*;
Serial port;

int x = 0;

void setup()
{
  size(1000, 256);
  println(Serial.list());
  port = new Serial(this, Serial.list()[0], 9600);
  background(255, 255, 255);
}

void draw()
{
  while(port.available() > 0) {
    final int y = port.read();
    point(x, y);
    ++x;
    if (x > 1000) x = 0;
  }
}
```

Processing läser det som kommer in på den seriella porten.

Så här gör koden:

- `import processing.serial.*;` : hämta all kod som behövs för att prata med en seriell port
- `Serial port` : skapa en ny seriell port och kalla den `port`
- `void setup(){}` : funktionen `setup` körs en gång vid start. Det som händer står inom måsvingarna
- `size(500, 500);` : skapa ett fönster med storleken 500 gånger 500 pixlar
- `println(Serial.list());` : skriv ut en lista över alla seriella portar i konsolen (den svarta delen längst ner i Processing)
- `port = new Serial(this, Serial.list()[0], 9600);` : vi delar upp det i delar:
- `port = new Serial()` : gör `port` till en ny seriell port ...
- `this,` : ... som används i den här filen ...
- `Serial.list()[0],` : ... och som är den första i listan över seriella portar (oftast är det Arduinon, annars måste du ändra talet `0`) ...
- `9600`: ... och som tar emot 9600 bitar per sekund
- `void draw() {}`: funktionen `draw` körs hela tiden efter start. Det som händer står inom måsvingarna
- `while(port.available() > 0) {}` : gör det som står inom måsvingarna bara när något kommer in på den seriella porten
- `int number` : skapa ett heltal som heter `number`
- `= port.read();` : ge `number` värdet av det som kommer in på den seriella porten
- `background(number);` : tolka `number` som en gråton och gör den till bakgrundsfärg. Vid 0 är bakgrunden svart, vid 255 är den vit

## 90.4. Uppgifter

- Klistra in koden i Processing
- Kör din kod genom att trycka på play-knappen längst upp till vänster
- Vrid potentiometern, vad ser du?
- Vad skulle hända om du inte delade `analogRead(A0)` med fyra i Arduino-koden? Prova!
