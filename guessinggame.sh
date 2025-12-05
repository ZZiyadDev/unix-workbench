#!/usr/bin/env bash
# File: guessinggame.sh

function guess_files {
    # Get the number of files in the current directory
    # 'ls -1' lists files one per line, 'wc -l' counts the lines
    local true_count=$(ls -1 | wc -l)

    while true; do
        echo "Guess how many files are in the current directory:"
        read user_guess

        # Check if the guess is correct, too high, or too low
        if [[ $user_guess -eq $true_count ]]; then
            echo "Congratulations! You guessed the correct number of files!"
            break
        elif [[ $user_guess -gt $true_count ]]; then
            echo "Your guess is too high. Please try again."
        else
            echo "Your guess is too low. Please try again."
        fi
    done
}
# Call the function to start the game
guess_files