#!/bin/bash

ajouter_tache() {
echo "Entrez la description de la tache :"
read description

if [ ! -f tass.txt ];then
id=1
else
id=$(wc -1 < tasks.txt)
id=$((id+1))
fi

echo "$id|$description|0" >> tasks.txt
echo "Tache ajoutee avec ID $id"

git add taskTool.sh  tasks.txt
git commit -m "ajout une fonction ajouter_tache"

