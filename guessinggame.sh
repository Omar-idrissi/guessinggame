#!/usr/bin/env bash

function count_files {
    ls -p | grep -v / | wc -l
}

correct_count=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $correct_count ]]
do
    echo "Enter your guess:"
    read guess

    if [[ $guess -lt $correct_count ]]
    then
        echo "Too low! Try again."
    elif [[ $guess -gt $correct_count ]]
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed the correct number of files."
    fi
done
