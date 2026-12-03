#!/usr/bin/env bash
read -p "Szamok (szokozzel): " -a nums
sum=0
for n in "${nums[@]}"; do
    sum=$((sum + n))
done
echo "Osszeg: $sum"
echo "Atlag: $((sum / ${#nums[@]}))"
