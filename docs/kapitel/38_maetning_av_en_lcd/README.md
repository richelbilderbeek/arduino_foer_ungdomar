# Lektion 38: Mätning av en LCD

En LCD är en komponent som visar saker, som bokstäver och symboler.
LCD är en förkortning av 'Liquid Crystal Display',
som är engelska för 'flytande kristall-skärm'.

## 38.1. Anslut till ett oscilloskop

![Anslutning till ett oscilloskop](maetning_av_en_lcd_anslutning.jpg)

- Koppla in en LCD-skärm som i kapitel 37
- Kör programmet 'Hello World'
- Koppla 'RS' till kanal 1 på ett oscilloskop
- Koppla 'E' till kanal 2 på oscilloskopet
- Ställ in oscilloskopet så att det visar båda samtidigt

'RS' betyder 'Register Select' och är det viktigaste stiftet.
När 'RS' är 0V betyder det att ett kommando är färdigt.
När 'RS' är 5V betyder det att ett kommando håller på att 'byggas upp'
av några datadelar.

'E' betyder 'Clock Enable' och är det näst viktigaste stiftet.
När det faller (dvs. går ner från 1V till 0V) betyder det
att nästa del av ett kommando kan byggas.

Ett kommando byggs upp av D4, D5, D6 och D7: de här fyra stiften
bildar tillsammans kombinationer, och varje kombination betyder
något.

## 38.2. Slutuppgift

Visa på ett oscilloskop hur många delar ett kommando har.
Tips: det finns en knapp 'Run | Stop' för att frysa oscilloskopets skärm.
Här nedanför finns olika (men båda korrekta!) möjliga resultat:

![Möjliga resultat](maetning_av_en_lcd_maetning_1_och_2.jpg)

