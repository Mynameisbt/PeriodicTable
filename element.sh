#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

  if [ -z "${1}" ]; then
    echo "Please provide an element as an argument."
  else
    if [ "${1}" -ge 0 ]; then
      ELEMENT_ID=$($PSQL "SELECT atomic_number from elements where atomic_number=$1 ")
    else
      ELEMENT_ID=$($PSQL "SELECT atomic_number from elements where symbol='$1' or name='$1' ")
    fi
    if [ -z "${ELEMENT_ID}" ]; then
      echo "I could not find that element in the database."
    else
      DATA=$($PSQL "SELECT elements.name,elements.symbol,atomic_mass,type,melting_point_celsius,boiling_point_celsius from properties join elements on elements.atomic_number=properties.atomic_number join types on types.type_id=properties.type_id where properties.atomic_number='$ELEMENT_ID'")
      IFS="|" read -r NAME SYMBOL MASS TYPE MELT BOIL<<< "$DATA"
      echo "The element with atomic number $ELEMENT_ID is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    fi
  fi
