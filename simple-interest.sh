#!/bin/bash

# Simple Interest Calculator
# Formula: SI = (P * R * T) / 100

set -euo pipefail

is_number() {
  [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]
}

read -r -p "Enter principal amount (P): " principal
read -r -p "Enter annual rate of interest (R in %): " rate
read -r -p "Enter time period in years (T): " time

if ! is_number "$principal" || ! is_number "$rate" || ! is_number "$time"; then
  echo "Error: Principal, rate, and time must be numeric values."
  exit 1
fi

simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')

echo "Simple Interest = $simple_interest"
