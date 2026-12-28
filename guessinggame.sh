#!/usr/bin/env bash
# Guess how many files are in the current directory.

function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

answer=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a whole number."
    elif (( 10#$guess < answer ))
    then
        echo "Too low. Try again."
    elif (( 10#$guess > answer ))
    then
        echo "Too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
