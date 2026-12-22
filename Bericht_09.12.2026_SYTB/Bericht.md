#  Bericht am 9.12.2026


- Fach: SYTB Übungen

- Thema: If

- Name: Jakob Kronberger

- Klasse: 3AHITS

- Datum: 9.12.2026

- Link zur Aufgabenstellung: https://github.com/HTL-Braunau-probst/SYTB-3-LAB-AHITS24/blob/main/0602_if_ue.md


### Übung (Maximum)
*Schreibe ein bash Skript, das 2 Zahlen als Argumente aus der Kommandozeile übernimmt. Die größere der beiden Zahlen soll ausgegeben* *werden.*

*Prüfe mit den Zahlenkombinationen:*

*1. 1 2*

*2. 2 2*

*3. 2 1*

Kommandos:
```sh
zahl1=$1
zahl2=$2

if [ "$zahl1" -gt "$zahl2" ]
then
echo "$zahl1"

else
echo "$zahl2"
fi
```

Kurze Erklärung: Zuerst habe ich zwei Variablen als Argumente angelegt, danach hab ich die Überprüfungen gemacht, zuerst wird geprüft ob `Zahl1>Zahl2` . Wenn das richtig ist, wird einfach die Zahl1 ausgegeben. Falls das nicht der Fall ist wirst du in einen else-Zweig weitergeleitet. Mit `fi` beendest du die Abfrage

- Ausgabe(wenn $1 > $2):
 ```sh
 $ ./Skript.sh 2 1 
 
 2
 ```
-> Bei der ersten if-Abfrage wird sofort die 2 ausgegeben, weil `zahl1>zahl2`

<br>

- Ausgabe(wenn $1 < $2):
 ```sh
 $ ./Skript.sh 1 2 
 
 2
 ```
 -> Diesmal wird über die else-Bedingung die 2 ausgegeben, weil `zahl2>zahl1`

 <br>

 - Ausgabe(wenn $1=$2):
 ```sh
 $ ./Skript.sh 2 2 
 
 2
 ```

 -> Es wird erneut über die else-Bedingung die Zahl 2 ausgegeben, weil die erste if-Abfrage nicht true ist

---

### Übung (Directory)

*Schreibe ein Skript makedir.sh, das mit einem Argument aufgerufen wird.*

*$ ./makedir.sh xyz*
*Ein Directory mit dem Namen xyz soll angelegt werden, falls es nicht* *existiert. Im Directory lege eine Datei mit dem Namen xyz.txt und Inhalt xyz* *an.*

*Existiert das Directory bereits, soll eine Fehlermeldung ausgegeben werden* *und das Skript mit Exit-Status 1 beendet werden.* 

Kommandos:
```sh
name=$1

if [ -d "$name" ]
then 
echo "Warning: Verzeichnis existiert schon"
exit 1

else
mkdir "$name"
echo "$name" > "$name/$name.txt" 
fi
```

-> Kurze Erklärung: 
- Zuerst legst du eine Variable an und legst sie als erstes Argument fest
- In der if-Abfrage prüfst du zuerst mit `-d` ob das übergebene Verzeichnis ein Verzeichnis ist und schon existiert. 
- Wenn das der Fall ist gibst du eine Warning aus und den exit Status
- Wenn das Verzeichnis nicht existiert, wirst du in die else-Bedingung weitergeleitet und dort wird zuerst das Verzeichnis erstellt
- Danach wird der Text über das `>` in die Datei übertragen, also zuerst wird eine Datei erstellt und der Text hineingeschrieben

### Tests: 

1. Verzeichnis existiert noch nicht: 

Kommando:
```sh
$ ./makedir.sh xyz
```

Ausgabe:
```
Es gibt keine Direkte Ausgabe, weil im else-Zweig kein Text ausgegeben wird aber das Verzeichnis xyz mit der beinhalteten Texdatei xyz mit dem Inhalt xyz wurde erfolgreich erstellt
```

2. Verzeichnis existiert bereits:

Kommando:
```sh
$ ./makedir.sh xyz
```

Ausgabe:
```
Warning: Verzeichnis existiert schon

```

-> Exit Status prüfen: 
```sh
$ echo $?
1
```
-> Wie im Skript geschrieben wird der richtie Exit Status ausgegeben

--- 

### Übung (Integritätscheck)
<i>
Beim Download von Software wird oft ein SHA-256 Hash angegeben. Damit kann geprüft werden, ob die Datei unverändert ist (z.B. nicht durch Angreifer manipuliert wurde).

Schreibe ein Skript checkhash.sh, das einen Dateinamen und den erwarteten Hash als Argumente übernimmt:

$ ./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8
Stimmt der Hash überein, soll OK: Datei ist unverändert ausgegeben werden.
Stimmt er nicht überein, soll WARNUNG: Datei wurde verändert! ausgegeben werden.
Existiert die Datei nicht, soll ein entsprechender Fehlertext ausgegeben werden.
Teste das Skript: Erzeuge mit echo -n "IF Uebung" > datei.txt eine Datei (Hash siehe oben), prüfe sie, ändere dann ein Zeichen und prüfe erneut.

Hinweise:

sha256sum datei.txt gibt den Hash und den Dateinamen aus – verwende cut, um nur den Hash zu erhalten.
Verwende command substitution, um den Hash in einer Variable zu speichern.

</i>


Kommandos: 
```sh
datei=$1
hash=$2

if [ -f "$datei" ]
then
    aktueller_hash=$(sha256sum "$datei" | cut -d " " -f 1)
    if [ "$aktueller_hash" = "$hash" ]
    then
        echo "OK: Die Datei ist unverändert"
    else
        echo "WARNUNG: Datei wurde verändert"
    fi
else
    echo "Fehler: Datei existiert nicht"
fi
```

Kurze Erklärung:

- Zuerst lege ich zwei Variablen als zu übergebende Argumente fest 
- Danach frage ich in der ersten if-Abfrage mit `-f "datei"` ab, ob die Datei schon erstellt wurde
- Falls das der Fall ist rechne ich  zuerst mit `sha256sum "$datei" ` den Wert in sha256 um und danach wird das erste Feld genommen und alles in die Variable `aktueller_hash` gespeichert
- Zu letzt prüfe ich ob der berechnete hash wert mit dem übergebenen übereinstimmt, falls das so ist wird ein text ausgegeben, falls das nicht übereinstimmt wird der text aus der else-Bedingung ausgegeben

### Testen: 

1. 
Kommando:
```sh
$ ./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8
```

Ausgabe: 
```sh
OK: Die Datei ist unverändert
```

-> Das bedeutet dass der übergebene Hash wert und der berechnete Hash wert der Datei übereinstimmen

2. 

-> Zuest habe ich noch bei dem Text `IF Uebung` das U durch ein kleines u ausgetauscht

Kommando:
```sh
$ ./checkhash.sh datei.txt 32e118ebc71cd84c58bdc61e01179d0bec87bd406c80e8baa9d68f097af162d8
```

Ausgabe: 
```sh
WARNUNG: Datei wurde verändert
```

-> Durch eine kleine Veränderung im Buchstaben ändert sich der Hash wert automatisch, deshalb erscheint eine Warunung

3. 

Kommando:
```sh
$ ./checkhash.sh unbekannt.txt 1234
```

Ausgabe:
```
Fehler: Datei existiert nicht
```

-> Die Datei die übergeben wird gibt es gar nicht deshalb wird die Fehlermeldung ausgegeben

--- 

### Challenge: Übung (Number Lines V1)

<i>
Schreibe ein Skript number.sh, das von der Kommandozeile aus aufgerufen werden kann.

Angenommen es gibt die Datei test.txt mit Inhalt:

```
bbb eins
ccc zwei
aaa drei
```
Grundsätzlich kann das Skript mit einer Datei als Argument ausgeführt werden:
```
$ ./number.sh test.txt
$ cat test.txt
```
```
1 bbb eins
2 ccc zwei
3 aaa drei
```
Es werden die einzelnen Zeilen nummeriert (dafür kann das Tool nl verwendet werden). Achtung: Das Skript soll die Datei verändern, nicht ausgeben.

Sollte die Datei nicht existieren, nicht lesbar (keine Leserechte) oder leer sein, soll ein entsprechender Fehlertext ausgegeben werden.

</i>


Kommando: 
```sh
datei1=$1




if [ ! -f "$datei1" ]
then
    echo "Warnung: Datei existiert nicht"

elif [ ! -r "$datei1" ]
then
    echo "Warnung: Keine Leserechte"

elif [ ! -s "$datei1" ]
then
    echo "Warnung: Datei ist leer"

else
    nl -w 1 -s " " "$datei1" > temp.txt
    mv temp.txt "$datei1"
fi
```

Kurze Erklärung: 

- Zuerst wird wieder eine Variable als Arguement deklariert
- In den nächsten Schritten prüfe ich ob die Datei existiert `(-f)` , sie Leserechte hat `(-r)` und ob sie leer ist `(-s)`
- Falls mit der Datei alles passt wird man in die else-Abfrage weitergeleitet
- Mit `nl` werden zuerst alle Zeilen der Datei numeriert, danach wird mit `-w 1 -s` die Mindestbreite der Zeilennummern festgelegt. `-s " "` fügt ein Leerzeichen zwischen Nummer und Text ein. Danach wird nur noch die Datei angegeben, die nummeriert werden soll und das Ergebnis wird dann in eine temporäre datei gespeichert
- Mit `mv` wird die ursprüngliche Datei durch `temp.txt` mit den nummerierten Zeilen ersetzt.

### Testen 

1. 
Kommando: 
```sh
 ./number.sh unbekannt.txt
 ```

Ausgabe:
```sh
Warnung: Datei existiert nicht
```




2. 

-> Zuerst Leserechte entfernen mit : `$ chmod -r test.txt`

Kommando:
```sh
./number.sh test.txt
```

Ausgabe:
```sh
Warnung: Keine Leserechte
```

3. 
-> Leere Datei anlegen : `$ touch leer.txt`

Kommando:
```sh
 ./number.sh leer.txt
 ```


Ausgabe: 
```sh
Warnung: Datei ist leer
```

4. 

-> Zuerst datei wieder auf den alten Stand zurücksetzen: `$ printf "bbb eins\nccc zwei\naaa drei\n" > test.txt`

Kommando:
```sh
$ ./number.sh test.txt
```
-> Nach diesem Befehl werden nur die Nummerierungen ausgeführt aber noch nichts ausgegeben deswegen überprüfe ich noch mit `cat test.txt` ob wirklich alles numeriert wurde

Eingabe:
```sh
cat test.txt
```

Ausgabe :
```sh
1 bbb eins
2 ccc zwei
3 aaa drei
```

-> Weil `test.txt` alle Rechte hat werden die Zeilen wie gewünscht nummeriert und kein fehlercode ausgegeben



--- 

Anmerkung: 
- Ich habe bei der Challange Übung KI benutzt weil ich nicht wusste wie ich nl benutzen sollte, und um es mehr zu verstehen, der Bericht ist aber vollkommen selbst verfasst 

- Nicht gemachte Aufgabe: 

-> Challenge: Übung (Number Lines V2) 