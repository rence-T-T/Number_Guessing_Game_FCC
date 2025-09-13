#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo Enter your username:
read USERNAME_INPUT

USER_INFORMATION=$($PSQL "select username, games_played, best_game from users where username = '$USERNAME_INPUT'")

echo "$USER_INFORMATION" | while IFS="|" read USERNAME GAMES_PLAYED BEST_GAME
do
if [[ -z $USERNAME  ]]
then
	echo "Welcome, $USERNAME_INPUT! It looks like this is your first time here."
	INSERT_NEW_USER=$($PSQL "insert into users (username) values ('$USERNAME_INPUT')")
else
	echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi
done

echo "Guess the secret number between 1 and 1000:"
read GUESS



NUMBER_OF_GUESSES=1

SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))

while [[ $GUESS != $SECRET_NUMBER ]]
do
(( NUMBER_OF_GUESSES++ ))

#echo " $GUESS : $SECRET_NUMBER "

	if [[ $GUESS =~ ^[0-9]+$ ]]
	then
		if [[ $GUESS < $SECRET_NUMBER ]]
		then
		echo "It's higher than that, guess again:"
		fi

		if [[ $GUESS > $SECRET_NUMBER ]]
	        then
	        echo "It's lower than that, guess again:"
	        fi

	else
	echo "That is not an integer, guess again:"
	fi

read GUESS

done

echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"



#Update Queries
USER_INFORMATION=$($PSQL "select username, games_played, best_game from users where username = '$USERNAME_INPUT'") #update the values after insertion
echo "$USER_INFORMATION" | while IFS="|" read USERNAME GAMES_PLAYED BEST_GAME
do
(( GAMES_PLAYED++ ))
UPDATE_GAMES_PLAYED=$($PSQL "update users set games_played = $GAMES_PLAYED where username = '$USERNAME'")


if [[ $NUMBER_OF_GUESSES < $BEST_GAME || $BEST_GAME == 0 ]]
then
	UPDATE_BEST_GAME=$($PSQL "update users set best_game = $NUMBER_OF_GUESSES where username = '$USERNAME'")
fi

done
