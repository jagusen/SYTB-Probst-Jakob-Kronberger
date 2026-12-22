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