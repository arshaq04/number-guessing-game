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
# ask for user input
# error if input not integer, print message

# print message if lower or higher

# if guessed correctly, print number of tries and what the secret number was