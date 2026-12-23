zahl1=$1
erg=0

for ((i = 1 ; i<=($zahl1) ; i++))
do
erg=$((erg + i))
done
echo "$erg"

