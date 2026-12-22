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





