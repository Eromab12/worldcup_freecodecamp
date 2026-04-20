#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

init=$($PSQL "TRUNCATE TABLE games, teams")
# Do not change code above this line. Use the PSQL variable above to query your database.
cat "games.csv"| tail -n +2 | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
# ID winner
WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$winner'")

# input of teams, I use to if because i dont know how to do it sorry...
if [[ -z $WINNER_ID ]]
then
  team_input=$($PSQL "INSERT INTO teams(name) VALUES ('$winner')")
  WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$winner'")
fi

OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$opponent'")

if [[ -z $OPPONENT_ID ]]
then
  team_input=$($PSQL "INSERT INTO teams(name) VALUES ('$opponent')")
  OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name = '$opponent'")

fi

#input of the games
GAME_DATA=$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ($year, '$round', $WINNER_ID, $OPPONENT_ID, $winner_goals, $opponent_goals) ")


done