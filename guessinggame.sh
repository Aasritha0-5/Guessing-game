#!/usr/bin/env bash
# File: guessinggame.sh

# Function to count the number of files in the current directory
function count_files {
  echo $(ls -1 | wc -l)
}

correct_count=$(count_files)
guess=-1

echo "---------------------------------------------"
echo " Welcome to the Guessing Game! "
echo "---------------------------------------------"
echo "Try to guess how many files are in this directory."

# Loop until user guesses correctly
while [[ $guess -ne $correct_count ]]
do
  read -p "Enter your guess: " guess

  if [[ $guess -lt $correct_count ]]
  then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct_count ]]
  then
    echo "Too high! Try again."
  else
    echo "🎉 Congratulations! You guessed the correct number: $correct_count"
    echo "---------------------------------------------"
  fi
done
