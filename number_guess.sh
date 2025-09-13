#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo Enter your username:
read USERNAME_INPUT

USER_INFORMATION=$($PSQL "select username, games_played, best_game from users where username = '$USERNAME_INPUT'")

echo $USER_INFORMATION | while IFS="|" read USERNAME GAMES_PLAYED BEST_GAME
do
if [[ -z $USER_INFORMATION  ]]
then
	echo "Welcome, $USER_NAME_INPUT! It looks like this is your first time here."
	INSERT_NEW_USER=$($PSQL "insert into users (username) values ('$USERNAME_INPUT')")
else
	echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi
done


echo "Guess the secret number between 1 and 1000:"
read GUESS

SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))

while [[ $GUESS != $SECRET_NUMBER ]]
do
	if [[ $GUESS > $SECRET_NUMBER ]]
	then
	echo "It's higher than that, guess again:"
	read GUESS
	fi

	if [[ $GUESS < $SECRET_NUMBER ]]
        then
        echo "It's lower than that, guess again:"
        read GUESS
        fi

	if [[ $GUESS =~ ^[0-9]+$ ]]
	then
	echo "That is not an integer, guess again:"
	fi
done

echo " $GUESS : $RANDOM_NUMBER "
echo "You guessed it in <number_of_guesses> tries. The secret number was <secret_number>. Nice job!"
