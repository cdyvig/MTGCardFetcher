#!/bin/bash

#Command structure: {file} {operation} {set code} {card number} {edition}
#Output to file with "add": {card name} \n {$price}

# Exit code 10: File given invalid
# Exit code 20: Invalid operation (not add or sum)
# Exit code 30: Set code invalid (not 3 characters)
# Exit code 40: Set number invalid (not a positive number less than 10000)  
# Exit code 50: Edition invalid (not empty or 1 character)

if ! [ -f "$1" ]; then
	exit 10
fi

if [ ${#2} -ne 3 ]; then
	exit 20
fi

if [ "$2" == "add" ]; then
	if [ ${#3} -ne 3 ]; then
		exit 30
	fi

	if [ $4 -gt 9999 ]; then
		exit 40
	elif [ $4 -lt 0 ]; then
		exit 40
	fi

	if [ ${#5} -gt 1 ]; then
		exit 50
	fi
fi

if [ "$2" == "add" ]; then
	if [ -z "$5" ]; then
		output=$(curl -sS -H "User-Agent: MTGCardFetcher" -H "Accept: */*" https://api.scryfall.com/cards/"$3"/"$4" | jq '.name, .prices.usd')
	elif [ "$5" = "f" ]; then
		output=$(curl -sS -H "User-Agent: MTGCardFetcher" -H "Accept: */*" https://api.scryfall.com/cards/"$3"/"$4" | jq '.name, .prices.usd_foil')
	fi
	echo "$output" | tr -d '"' | sed '2s/^/$/' | tee -a $1
elif [ "$2" == "sum" ]; then
	sum=0
	while read -r line; do
		if [[ "$line" == "$"* ]]; then
			val=$(echo "$line" | tr -d '$')
			sum=$(echo "$sum + $val" | bc)
		fi
	done < $1
	echo "\$$sum"
else
	exit 20
fi

