

name=$1

if [ -d "$name" ]
then 
echo "Warning: Verzeichnis existiert schon"
exit 1

else
mkdir "$name"
echo "$name" > "$name/$name.txt" 
fi


