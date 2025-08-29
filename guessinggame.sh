#!/bin/bash

# Function to count the number of files in the current directory
count_files() {
    echo $(ls -1 | wc -l)
}

# Function to prompt user for a guess
guess_game() {
    local correct_number=$(count_files)
    local guess=-1

    echo "Welcome to the guessing game!"
    echo "Can you guess how many files are in the current directory?"

    while [ $guess -ne $correct_number ]; do
        read -p "Enter your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
        elif [ $guess -lt $correct_number ]; then
            echo "Too low! Try again."
        elif [ $guess -gt $correct_number ]; then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed the correct number: $correct_number"
        fi
    done
}

# Start the game
guess_game
