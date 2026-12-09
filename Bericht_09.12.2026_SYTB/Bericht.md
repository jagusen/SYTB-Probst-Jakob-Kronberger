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

Kurze Erklärung: Zuerst habe ich zwei Variablen als Argumente angelegt, danach hab ich die Überprüfungen gemacht, zuerst wird geprüft ob `Zahl1>Zahl2`. Wenn das richtig ist, wird einfach die Zahl1 ausgegeben. Falls das nicht der Fall ist wirst du in eine else-Abfrage weitergeleitet. Mit `fi` beendest du die Abfrage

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

<i>
