#!/bin/bash

read -p "Enter first number: " a
read -p "Enter operator (+, -, *, /): " op
read -p "Enter second number: " b

case $op in
  +) echo "Result: $(echo "$a + $b" | bc)" ;;
  -) echo "Result: $(echo "$a - $b" | bc)" ;;
  \*) echo "Result: $(echo "$a * $b" | bc)" ;;
  /)
    if [ "$b" -eq 0 ]; then
      echo "Error: Division by zero"
    else
      echo "Result: $(echo "scale=2; $a / $b" | bc)"
    fi ;;
  *) echo "Invalid operator" ;;
esac
