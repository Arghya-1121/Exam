#!/bin/bash
D=$((($2 * $2) - (4 * $1 * $3)))
if [[ $D -ge 0 ]]; then
    sqrt=$(echo "scale=5; sqrt($D)" | bc -l)
    r1=$(echo "scale=5; (-$2 + $sqrt) / (2*$1)" | bc -l)
    r2=$(echo "scale=5; (-$2 - $sqrt) / (2*$1)" | bc -l)
    echo "Roots are real and distinct: $r1 and $r2"
else
    sqrt=$(echo "scale=5; sqrt(-1*$D)" | bc -l)
    realPart=$(echo "scale=5; -$2 / (2*$1)" | bc -l)
    imagPart=$(echo "scale=5; $sqrt / (2*$1)" | bc -l)
    echo "Roots are complex: $realPart + ${imagPart}i and $realPart - ${imagPart}i"
fi
