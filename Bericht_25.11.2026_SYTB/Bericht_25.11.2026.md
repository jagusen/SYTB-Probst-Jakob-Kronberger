#  Bericht am 25.11.2026


- Fach: SYTB Übungen

- Thema: test

- Name: Jakob Kronberger

- Klasse: 3AHITS

- Datum: 25.11.2026

- Link zur Aufgabenstellung: https://github.com/HTL-Braunau-probst/SYTB-3-LAB-AHITS24/blob/main/0502_test_ue.md


*Löse alle Aufgaben mit Hilfe von test bzw. [ ] und && / || – noch ohne if.*

### Übung (Datei zu groß V1)
*Schreibe ein Skript, das einen Dateinamen als Argument übernimmt. Hat die Datei mehr als 100 Bytes, soll der Text Datei ist zu groß ausgegeben werden.*

*Hinweise:*

*Die Dateigröße kann mit stat --printf="%s" datei.txt ermittelt werden.*
*Verwende command substitution, um die Dateigröße weiterzuverwenden.*


Kommandos(Im Skript):
```sh
datei=$1


groesse=$(stat --printf="%s" "$datei")


$ test "$groesse" -gt 100 && echo "Datei ist zu groß"
```

Ausgabe
```sh
$ ./Skript.sh datei.txt
Datei ist zu groß
```
-> Kurze Erklärung:
- Zuerst lege ich fest dass die Variable `datei` als erstes Argument übergeben wird, um die Größe von datei.txt zu ermitteln benutze ich `groesse=$(stat --printf="%s" "$datei")` und speichere es in der Varialbe groesse . Am Ende vergleiche ich ob `groesse` größer als 100 ist und falls dies der Fall ist wird `Datei ist zu groß aus` ausgegeben

---

### Übung (Datei zu groß V2)

*Erweitere das Skript: Hat die Datei nicht mehr als 100 Bytes, soll der Text Größe OK ausgegeben* *werden.*

Kommando:
```sh
$ test "$groesse" -gt 100 && echo "Datei ist zu groß" || echo "Größe OK"
```

Ausgabe:
```sh
$ ./Skript.sh datei.txt
Größe OK
```

-> Kurze Erklärung:
- Das einzige was ich hier verändert hab ist, dass ich am Ende noch zwei Pipes und einen weiteren echo-Befehl hinzugefügt habe. Somit wirkt es wie eine if-else Bedingung, sprich wenn die Datei kleiner oder gleich 100 Bytes ist wird `Größe OK` ausgegeben

---


### Übung (Dir Creator)

*Schreibe ein Skript, das den Namen eines Verzeichnisses als Argument übernimmt. Das Verzeichnis* *soll angelegt werden, wenn es noch nicht existiert. Gibt es das Verzeichnis schon, soll eine* *Warnung und der Inhalt des Verzeichnisses angezeigt werden.*

*Hinweis: Informiere dich in der man page von test über die Optionen für Dateien und Verzeichnisse.*

Kommando:
```sh
Verzeichnis=$1

test -d "$Verzeichnis" && echo "Warning: Verzeichnis existiert schon" && echo "Inhalt:" && ls "$Verzeichnis" || (mkdir "$Verzeichnis" && echo "Verzeichnis erstellt")
```

Ausgabe 1 (Verzeichnis existiert):
```sh
$ ./Skript2.sh Test_Ordner

Warning: Verzeichnis existiert schon
Inhalt
Textdatei.txt
```

Ausgabe 2 (Verzeichnis existiert nicht):
```sh
$ ./Skript2.sh Ordner

Verzeichnis erstellt
```
<br>

-> Kurze Erklärung:
- Zuerst lege ich die Variable `Verzeichnis` als erstes Argument fest

- Dann teste ich mit `test -d` ob es ein Verzeichnis ist und ob es bereits existiert

- Der Rest funktioniert wieder so ähnlich wie eine if-else Bedingung also wenn die Variable `Verzeichnis` ein Verzeichnis ist und bereits existiert wird die Warnung ausgegeben und der Inhalt des Verzeichnises, wenn das nicht der Fall ist wird das Verzeichnis erstellt und der dazugehörige echo-Befehl ausgegeben

---

### Challenge: Übung (Klassenkassa)

*Erstelle ein Skript filter_list.sh, das aus einer Liste nur die Einträge ausgibt, deren Betrag* *in einem vorgegebenen Bereich liegt.*

*Argumente:*

*1. Textdatei*
*2. Betrag min*
*3. Betrag max*

*Verwende zum Testen die Datei klassenkassa.csv.*

*Hinweis: Der Betrag steht in der 3. Spalte. Diese Aufgabe ist mit Hilfe einer Schleife oder awk* *zu lösen.*

Kommandos (Im Skript):
```sh
Textdatei=$1
Betrag_min=$2
Betrag_max=$3

awk -F "," -v min="$Betrag_min" -v max="$Betrag_max" '$3 >= min && $3 <= max' "$Textdatei"
```

Ausgabe:
```sh
$ ./filter_list.sh klassenkassa.csv 10 20
Sophia,22.09.2023,15,Werkstatt
Lena,18.09.2023,13,Werkstatt
Jana,20.10.2023,11,Bücher
Laura,05.11.2023,20,Kopierkosten
Leonie,06.11.2023,20,Kopierkosten
Felix,11.11.2023,10,Walter
Sarah,08.11.2023,18,Kopierkosten
Emma,26.10.2023,10,Walter
Janina,02.10.2023,10,Walter
Max,22.09.2024,16,Bücher
...
```


-> Kurze Erklärung:
- `Textdatei` , `Betrag_min` und `Betrag_max` sind die zu übergebenden Argumente
- `awk` : Die Datei wird Zeile für Zeile durchlaufen 
- Das `-F` legt das Spaltentrennzeichen fest und mit `-v` werden der min und max Betrag an awk übergeben
- Danach werden die Vergleiche gemacht ob der Inhalt der dritten Spalte größer oder gleich als der Min-Betrag ist und kleiner oder gleich als der Max-Betrag ist 
- Wenn das erfüllt ist wird die Zeile ausgegeben

--- 

<br>

Anmerkung: 
- Bei der Aufgabe `Challenge: Übung (Klassenkassa)` habe ich KI verwendet um den Befehl mehr zu verstehen 