
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the correct answer
correct_answer=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the guess
guess=0

# Repeat until the correct answer is found
while [ "$guess" -ne "$correct_answer" ]
do
    echo -n "Enter your guess: "
    read guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid positive number."
        guess=0
    elif [ "$guess" -lt "$correct_answer" ]; then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_answer" ]; then
        echo "Your guess is too high. Try again!"
    fi
done

# Congratulate the user
echo "Congratulations! You guessed correctly!"
echo "The number of files is $correct_answer."
