#!/bin/bash

# Number guessing game

PSQL="psql --username=freecodecamp --dbname=number_guess --tuples-only --no-align -c"

echo -e "\n~~~~~ Number Guessing Game ~~~~~\n"

SECRET_NUMBER=$((RANDOM%1000 + 1))

echo Enter your username:
read USERNAME

#Check if username exists
USERNAME_CHECK_RESULT=$($PSQL "SELECT * FROM users WHERE username='$USERNAME'")

#If does not exist
if [[ -z $USERNAME_CHECK_RESULT ]]
then
  echo Welcome, $USERNAME! It looks like this is your first time here.
  GAMES_PLAYED=0
  BEST_GAME=999999
  INSERT_NEW_USER_RESULT=$($PSQL "INSERT INTO users(username,games_played,best_game) VALUES ('$USERNAME',$GAMES_PLAYED,$BEST_GAME)")
else
  #If exists
  GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username='$USERNAME'")
  BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username='$USERNAME'")
  echo Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.
fi

#Number guessing loop

function GUESS_LOOP {
  #Text show
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  #Get guess
  read NUMBER_GUESS

  #If not an integer
  if [[ ! $NUMBER_GUESS =~ ^[0-9]+$ ]]
  then
    ((TRIES += 1))
    GUESS_LOOP 'That is not an integer, guess again:'
  else
    #If lower than secret number
    if [[ $NUMBER_GUESS -lt $SECRET_NUMBER ]]
    then
      ((TRIES += 1))
      GUESS_LOOP "It's higher than that, guess again:"

    #If higher than secret number
    elif [[ $NUMBER_GUESS -gt $SECRET_NUMBER ]]
    then
      ((TRIES += 1))
      GUESS_LOOP "It's lower than that, guess again:"

    #If is the secret number
    else
      #Update database info
      ((GAMES_PLAYED += 1))
      if [[ $TRIES < $BEST_GAME ]]
      then
        NEW_BEST_GAME=$TRIES
      else
        NEW_BEST_GAME=$BEST_GAME
      fi

      UPDATE_DATABASE_RESULT=$($PSQL "UPDATE users SET games_played=$GAMES_PLAYED, best_game=$NEW_BEST_GAME WHERE username='$USERNAME'")
      echo You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!
    fi
  fi 
}

TRIES=1
GUESS_LOOP 'Guess the secret number between 1 and 1000:'