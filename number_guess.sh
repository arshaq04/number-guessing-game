#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# prompts for username
echo "Enter your username: "
read -r ENTER_USERNAME
# use data query to retrive user info
USER_EXISTS=$($PSQL "SELECT username FROM users WHERE username = '$ENTER_USERNAME'")

if [[ -z $USER_EXISTS ]]
then
  # insert into the database
  $PSQL "INSERT INTO users(username) VALUES('$ENTER_USERNAME');"
  # if doesn't exist welcome message with username entered
  echo -e "Welcome, $ENTER_USERNAME! It looks like this is your first time here.\n"
else
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$ENTER_USERNAME'")
  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) FROM games WHERE user_id = $USER_ID")
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id = $USER_ID")
  # if exists welcome message with username, games played and best number of guesses
  echo -e "\nWelcome back, $ENTER_USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.\n"
fi

# start game function
game() {
  # Generate secret number between 1 and 1000
  SECRET_NUMBER=$((RANDOM % 1000 + 1))
  # ask for user input
  echo "Guess the secret number between 1 and 1000: "
  read GUESS
  # error if input not integer, print message
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again: "
  fi

  while [[ ! $GUESS = $SECRET_NUMBER ]]
  do
    # print message if lower or higher
    if [[ $GUESS < $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again: "
    elif [[ $GUESS > $SECRET_NUMBER ]]
    then
      echo "It's higher than that, guess again: "
      # if guessed correctly, print number of tries and what the secret number was
    else
      echo "You guessed it in $BEST_GAME tries. The secret number was $SECRET_NUMBER. Nice job!"
    fi
  done
}
game
