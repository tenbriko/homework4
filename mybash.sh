#!/bin/bash

# Gives the total amount from the roll of the number of dice provided, with an specified number of sides. 
# Usage: ./mybash.sh <number_of_dice> <sides_per_die>
# I used the internet to research on what's the best way to use a variable in a range in a for loop. Which I found out that the command "seq" is the best tosequence amount of numbers and create a range.
# Also I used the internet to understand on how to push my assignment to github with using a token as a password. 



dice_amount=$1
sides_amount=$2
amount=0

if [ "$dice_amount" -le 0 ] || [ "$sides_amount" -le 0 ]; then
	echo "Invaild Inputs, Try Again"
	
else
	for dice in $(seq 1 $dice_amount)
	do
		roll=$(( $RANDOM % $sides_amount + 1 ))
		echo "Dice $dice rolled: $roll"
		amount=$(( amount + roll))
		echo "Counting Total = $amount"

	done
	echo "Total Amount: $amount"
fi
