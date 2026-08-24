
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only  -c"
GET_PROPERTIES(){
  IDENTITY=$($PSQL "SELECT * FROM elements WHERE atomic_number=$1")
  echo "$IDENTITY" | while read NUM BAR SYMBOL BAR NAME
    do
    PROPERTIES=$($PSQL "SELECT * FROM properties WHERE atomic_number=$1")
    echo $PROPERTIES | while read NUM BAR ATOMIC_MASS BAR MELTING_POINT BAR BOILING_POINT BAR TYPE_ID
      do
        TYPE=$($PSQL "SELECT * FROM types WHERE type_id=$TYPE_ID")
        echo $TYPE | while read TYPE_ID BAR TYPEE
        do
          echo "The element with atomic number $NUM is $NAME ($SYMBOL). It's a $TYPEE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
        done
      done     
    done
    
}

if [[ $1 ]]
  then
    SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE name='$1'")
  if [[ -z $SYMBOL ]]
    then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$1'")
    if [[ -z $ATOMIC_NUMBER ]]
      then
      if [[ "$1" =~ ^-?[0-9]+$ ]]
        then
        SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$1")
        if [[ -z $SYMBOL ]]
          then
          echo I could not find that element in the database.
        else
          NUMBER=$1
          GET_PROPERTIES $NUMBER
        fi
      else 
        echo I could not find that element in the database.
      fi
    else
      NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$1'")
      GET_PROPERTIES $NUMBER
    fi
  else
    NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name='$1'")
    GET_PROPERTIES $NUMBER
  fi
else
  
  echo Please provide an element as an argument.

fi
