#!/usr/bin/env bash
# simple-interest.sh
# Simple script to calculate Simple Interest

echo "=== Simple Interest Calculator ==="

# Take inputs
read -p "Enter Principal Amount (P): " P
read -p "Enter Annual Interest Rate (%) (R): " R
read -p "Enter Time in Years (T): " T

# Check if inputs are numeric
if ! [[ $P =~ ^[0-9]+([.][0-9]+)?$ && $R =~ ^[0-9]+([.][0-9]+)?$ && $T =~ ^[0-9]+([.][0-9]+)?$ ]]; then
  echo "❌ Invalid input. Please enter numbers only."
  exit 1
fi

# Calculate simple interest
SI=$(echo "scale=2; $P * $R * $T / 100" | bc)
TOTAL=$(echo "scale=2; $P + $SI" | bc)

# Print result
echo ""
echo "Principal : $P"
echo "Rate (%)  : $R"
echo "Time (yrs): $T"
echo "---------------------------"
echo "Simple Interest : $SI"
echo "Total Amount    : $TOTAL"
