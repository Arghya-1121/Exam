#!/bin/bash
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
D=$((b * b - 4 * a * c))
if [ $D -gt 0 ]; then
    sqrtD=$(echo "scale=5; sqrt($D)" | bc -l)
    root1=$(echo "scale=5; (-$b + $sqrtD) / (2*$a)" | bc -l)
    root2=$(echo "scale=5; (-$b - $sqrtD) / (2*$a)" | bc -l)
    echo "Roots are real and distinct: $root1 and $root2"
elif [ $D -eq 0 ]; then
    root=$(echo "scale=5; -$b / (2*$a)" | bc -l)
    echo "Roots are real and equal: $root"
else
    sqrtD=$(echo "scale=5; sqrt(-$D)" | bc -l)
    realPart=$(echo "scale=5; -$b / (2*$a)" | bc -l)
    imagPart=$(echo "scale=5; $sqrtD / (2*$a)" | bc -l)
    echo "Roots are complex: $realPart + ${imagPart}i and $realPart - ${imagPart}i"
fi
