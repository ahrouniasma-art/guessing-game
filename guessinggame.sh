#!/bin/bash

count_files() {
    find . -maxdepth 1 -type f | wc -l
}

actual=$(count_files)
guess=0

while [ "$guess" -ne "$actual" ]
do
    echo "How many files are in the current directory?"
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        guess=0
    elif [ "$guess" -lt "$actual" ]; then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$actual" ]; then
        echo "Too high! Try again."
    fi
done

echo "Congratulations! You guessed correctly!"
