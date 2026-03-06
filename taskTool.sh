#!/bin/bash

ajouter_tache() {
echo "Entrez la description de la tache :"
read description

if [ ! -f tass.txt ];then
	id=1
else
	id=$(wc -1 < tasks.txt)
i	d=$((id+1))
fi

echo "$id|$description|0" >> tasks.txt
echo "Tache ajoutee avec ID $id"

git add taskTool.sh  tasks.txt
git commit -m "ajout une fonction ajouter_tache"

}

supprimer_tache(){
echo "Entrez L'ID de la tache a supprimer :"
read id 

while read line 
do 
task_id=$(echo $line | cut -d'|' if1)

	if [ "$task_id" != "$line" ];then
fi

done < taskes.txt

mv temp.txt tasks.txt
git commit -m "ajout une fonction supprimer_tache"
}

marquer_terminee(){
echo "Entrez l'ID de la tache terminee :"
read id
> temp.txt

while read line 
do 
task_id=$(echo $line | cut -d'|' -f1)
	if [ "$task_id" "id" ];then
	description=$(echo $line | cut -d'|' -f2)
	echo "$task_id|$description|1" >> temp.txt
else
	echo "$line" >> temp.txt
fi

done < tasks.tst
mv temp.txt tasks.txt

git add taskTool.sh tasks.txt
git commit " ajout une fonction un marquent_terminee"
}

