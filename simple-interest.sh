#!/usr/bin/env bash
#
# simple-interest.sh
# A Bash script that computes simple interest from user input.
#
# Formula: SI = (Principal * Rate * Time) / 100
#          Amount = Principal + SI

set -euo pipefail

# Check that a value is a valid non-negative number (integer or decimal).
is_number() {
    [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]
}

echo "======================================"
echo "      Simple Interest Calculator      "
echo "======================================"

# Read the three input fields from the user.
read -r -p "Enter the principal amount: " principal
read -r -p "Enter the rate of interest (in %): " rate
read -r -p "Enter the time period (in years): " time_period

# Strip a trailing carriage return if the input came from a Windows environment.
principal=${principal%$'\r'}
rate=${rate%$'\r'}
time_period=${time_period%$'\r'}

# Validate the inputs.
if ! is_number "$principal"; then
    echo "Error: principal must be a non-negative number." >&2
    exit 1
fi

if ! is_number "$rate"; then
    echo "Error: rate of interest must be a non-negative number." >&2
    exit 1
fi

if ! is_number "$time_period"; then
    echo "Error: time period must be a non-negative number." >&2
    exit 1
fi

# Calculate simple interest and total amount with awk (no bc dependency).
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time_period" \
    'BEGIN { printf "%.2f", (p * r * t) / 100 }')
amount=$(awk -v p="$principal" -v i="$interest" \
    'BEGIN { printf "%.2f", p + i }')

echo "--------------------------------------"
echo "Principal:        $principal"
echo "Rate of interest: $rate%"
echo "Time period:      $time_period year(s)"
echo "--------------------------------------"
echo "Simple Interest:  $interest"
echo "Total Amount:     $amount"
echo "======================================"
