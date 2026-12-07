
Verzeichnis=$1

test -d "$Verzeichnis" && echo "Warning: Verzeichnis existiert schon" && echo "Inhalt:" && ls "$Verzeichnis" || (mkdir "$Verzeichnis" && echo "Verzeichnis erstellt")

