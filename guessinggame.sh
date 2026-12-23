#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

function count_files {
    # Compte les fichiers non cachés, sans les dossiers
    ls -p | grep -v / | wc -l
}

total=$(count_files)

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    echo "Entrez votre réponse :"
    read -r guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif (( 10#$guess < total ))
    then
        echo "Trop bas ! Essayez encore."
    elif (( 10#$guess > total ))
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations, vous avez trouvé !"
        break
    fi
done
