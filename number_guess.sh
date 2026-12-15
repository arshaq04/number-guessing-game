#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -C"

# prompts for username
# if exists welcome message with username, games played and best number of guesses
# use data query to retrive user info

# if doesn't exist welcome message with username entered
# then insert into the database

# start game function
# ask for user input
# error if input not integer, print message

# print message if lower or higher

# if guessed correctly, print number of tries and what the secret number was