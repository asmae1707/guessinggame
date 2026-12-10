#!/usr/bin/env bash
# guessinggame.sh - guess how many files are in the current directory

# FUNCTION: counts the files in the current directory
function count_files() {
  ls -1 | wc -l
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# LOOP: keep asking until the guess is correct
while true
do
  read -p "Enter your guess: " guess

  # IF STATEMENT: compare the guess with the real number
  if ! [[ "$guess" =~ ^[0-9]+$ ]]
  then
    echo "Please enter a valid number."
  elif [[ $guess -lt $actual ]]
  then
    echo "Too low! Try again."
  elif [[ $guess -gt $actual ]]
  then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed correctly."
    break
  fi
done
