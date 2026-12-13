
#!/bin/bash

# Function to count files in current directory
function count_files {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number of files
correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Ask the user to guess
while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$correct" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct" ]; then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! Your guess is correct!"
        break
    fi
done
