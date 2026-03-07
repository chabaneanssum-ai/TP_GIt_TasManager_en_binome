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
	echo "$line" >> temp.txt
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

afficher_taches(){
if [ ! -f tasks.txt ];then
echo "Aucune tache enregistree."
return
fi
echo "============================"
echo "      LISTE DES TACHE      "
echo "============================"

while read line
do
id=$(echo $line | cut -d'|' -f1)
desc=$(echo $line | cut -d'|' -f2)
status=$(echo $line | cut -d'|' -f3)

if [ "$status" = "1" ]; then
echo "[^] $id - $desc (terminee)"
else
echo "[ ] $id - $desc (En cours)"
fi 

done < tasks.txt

git add tasks.txt
git commit "ajout fonction afficher_taches"
}

while true
do
echo "1. ajouter tache "
echo "2. suprimer une tache"
echo "3. marque tache terminee"
echo "4. Afficher une tache"
echo "5. Quitter"

read choix

case $choix in
1) ajouter_tache ;;
2) supprimer_tache ;;
3) marquer_terminee ;;
4) afficher_taches ;;
5) exit ;;
*) echo "Choix invalide" ;;
esac
done 
}
