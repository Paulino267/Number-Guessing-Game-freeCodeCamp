#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

NUMBER=$(( RANDOM % 1000 +1 ))

USERNAME_HIST=($($PSQL "SELECT username FROM guess"))

echo ${USERNAME_HIST[*]}

if [[ ${USERNAME_HIST[@]} =~ $USERNAME ]]
then 
INDEX=$($PSQL "SELECT guess_id FROM guess WHERE username='$USERNAME'")
GAMES_PLAYED=$($PSQL "SELECT games_played FROM guess WHERE guess_id=$INDEX")
BEST_GAMES=$($PSQL "SELECT best_game FROM guess WHERE guess_id=$INDEX")

echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAMES guesses."

else
echo "Welcome, $USERNAME! It looks like this is your first time here."
fi

echo "Guess the secret number between 1 and 1000:"

read GUESS_NUMBER 

N=1
while [[ $GUESS_NUMBER != $NUMBER ]]; do

  if (( $GUESS_NUMBER > $NUMBER )) && [[ $GUESS_NUMBER =~ [0-9]+ ]]
  then
  echo "It's lower than that, guess again:"
  (( N++ ))
  read GUESS_NUMBER

  elif(( $GUESS_NUMBER < $NUMBER )) && [[ $GUESS_NUMBER =~ [0-9]+ ]]
  then
  echo "It's higher than that, guess again:"
  (( N++ ))
  read GUESS_NUMBER

  elif (( $GUESS_NUMBER == $NUMBER )) && [[ $GUESS_NUMBER =~ [0-9]+ ]]
  then
  echo "You guessed it in $N tries. The secret number was $NUMBER. Nice job!"

  elif [[ ! $GUESS_NUMBER =~ [0-9]+ ]]
  then
  echo "That is not an integer, guess again:"
  (( N++ ))
  read GUESS_NUMBER
  fi

done

echo "You guessed it in $N tries. The secret number was $NUMBER. Nice job!"


# rectify database

# if user repeated
if [[ ${USERNAME_HIST[@]} =~ $USERNAME ]]
then
(( GAMES_PLAYED++ ))

GAMES_PLAYED_RESULT=$($PSQL "UPDATE guess SET games_played=$GAMES_PLAYED WHERE username='$USERNAME'")
  if [[ $N < $BEST_GAMES ]]
  then
  BEST_GAMES_RESULT=$($PSQL "UPDATE guess SET best_game=$N WHERE username='$USERNAME'")
  fi

# new user
else

LEN=${#USERNAME_HIST[@]}
(( LEN++ ))
NEW_RECORD=$($PSQL " INSERT INTO guess(guess_id, username, best_game, games_played) VALUES($LEN, '$USERNAME', $N, 1)")

fi