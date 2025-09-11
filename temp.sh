#!/bin/bash

# Read coefficients
echo -n "Enter coefficient a: "
read a
echo -n "Enter coefficient b: "
read b
echo -n "Enter coefficient c: "
read c

if [ "$a" -eq 0 ]; then
    echo "This is not a quadratic equation (a=0)."
    exit 1
fi

# Discriminant
D=$((b * b - 4 * a * c))

if [ $D -gt 0 ]; then
    # Try integer square root (only works if D is perfect square)
    sqrtD=$(echo "scale=0; sqrt($D)" | awk '{print int(sqrt($1))}')

    if [ $((sqrtD * sqrtD)) -eq $D ]; then
        root1=$(((-b + sqrtD) / (2 * a)))
        root2=$(((-b - sqrtD) / (2 * a)))
        echo "Roots are real and distinct (integers): $root1 and $root2"
    else
        echo "Roots are real but not integers (cannot compute without bc)."
    fi

elif [ $D -eq 0 ]; then
    root=$((-b / (2 * a)))
    echo "Roots are real and equal: $root"

else
    echo "Roots are complex (cannot compute without bc)."
fi
