#!/bin/bash

# Ask the user for two numbers
read -p "Enter first number: " num1
read -p "Enter second number: " num2

# Perform arithmetic operations
echo "Results:"
echo "$num1 + $num2 = $((num1 + num2))"
echo "$num1 - $num2 = $((num1 - num2))"
echo "$num1 * $num2 = $((num1 * num2))"

# Check for division by zero
if [ "$num2" -eq 0 ]; then
    echo "Cannot divide by zero."
else
    echo "$num1 / $num2 = $((num1 / num2))"
fi
