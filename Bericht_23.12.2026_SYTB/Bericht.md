# Bericht am 23.12.2026

- Name: Jakob Kronberger
- Klasse: 3AHITS 
- Datum: 23.12.2026
- Thema: for-Schleife
- Fach: SYTB Übungen





### Übung (Summe)
<i>
Schreibe ein Skript summe.sh, das eine Zahl N als Argument übernimmt. Mit einer Schleife sollen alle Zahlen von 1 bis N aufsummiert und das Ergebnis ausgegeben werden.

$ ./summe.sh 100
5050
Hinweise:

Verwende eine Schleife mit Schleifenzähler (for (( ))) oder eine while Schleife.
Rechne mit arithmetic expansion $(( )).

</i>

**Kommandos:**
```sh
N=$1
erg=0

for ((i = 1 ; i<=($N) ; i++))
do
erg=$((erg + i))
done
echo "$erg"
```

-> Kurze Erklärung: 
- Zuerst deklariere ich zwei Variablen (`N , erg `), `N` ist grob gesagt die "Durchlauf-Variable" , zur bestimmung wie viele Durchläufe die for schleife macht. In der Variable `erg` wird dann das fertige Ergebnis gespeichert 
- Zuerst setze ich `erg` auf 0 und bei jedem Durchlauf wird erg um die grösse von i erhöht bzw verändert :

-> Erster Durchlauf: `erg = 0 + 1` -> erg = 1
-> Zweiter Durchlauf: `erg = 1 + 2` -> erg = 3

- Am Ende geb ich das Ergebnis aus

**Ausgabe:**
```sh
$ ./summe.sh 4
10
```