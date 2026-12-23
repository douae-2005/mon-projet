#!/usr/bin/env bash

ask_guess() {
  echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
  read -r guess
}

file_count=$(ls -1A | wc -l)
guessed=0

while [ "$guessed" -eq 0 ]; do
  ask_guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Veuillez entrer un nombre entier valide."
  elif [ "$guess" -lt "$file_count" ]; then
    echo "Votre estimation est trop basse. Essayez encore."
  elif [ "$guess" -gt "$file_count" ]; then
    echo "Votre estimation est trop haute. Essayez encore."
  else
    echo "Félicitations ! Vous avez deviné le bon nombre de fichiers ($file_count)."
    guessed=1
  fi
done
