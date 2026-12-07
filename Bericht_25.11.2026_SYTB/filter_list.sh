

Textdatei=$1
Betrag_min=$2
Betrag_max=$3

awk -F "," -v min="$Betrag_min" -v max="$Betrag_max" '$3 >= min && $3 <= max' "$Textdatei"


