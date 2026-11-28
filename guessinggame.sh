#!/usr/bin/env bash

# Count regular files in the current directory, not subdirectories.
count_files() {
    find . -maxdepth 1 -type f  -exec printf '.' ';' | wc -c
}

correct=$(count_files | tr -d '[:space:]')
echo "How many files are in the current directory?"

while true; do
    if ! read -r -p "Enter your guess: " guess; then
        exit 1
    fi

    # Only non-negative whole numbers are accepted.
guess=${guess%$'\r'}
if [[ -z $guess || $guess == *[!0-9]* ]]; then
        echo "Please enter a non-negative whole number."
        continue
    fi

    # Remove leading zeros to avoid octal interpretation.
    while [[ $guess == 0* && ${#guess} -gt 1 ]]; do
        guess=${guess#0}
    done

    if [[ $guess == "$correct" ]]; then
        echo "Congratulations! You guessed correctly!"
        break
    elif (( ${#guess} > ${#correct} )) || { (( ${#guess} == ${#correct} )) && [[ $guess > $correct ]]; }; then
        echo "Too high! Try again."
    else
        echo "Too low! Try again."
    fi
done
