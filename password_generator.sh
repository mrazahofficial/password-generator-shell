#!/bin/bash

echo "===== Password Generator Script ====="

# Function to validate numeric input
is_number() {
    [[ $1 =~ ^[0-9]+$ ]]
}

# Ask for password length
while true
do
    echo -n "Enter length of password: "
    read PASS_LEN

    if is_number "$PASS_LEN" && [ "$PASS_LEN" -gt 0 ]; then
        break
    else
        echo "❌ Invalid input. Only numbers are allowed."
    fi
done

# Ask how many passwords to generate
while true
do
    echo -n "Enter how many passwords you want: "
    read PASS_COUNT

    if is_number "$PASS_COUNT" && [ "$PASS_COUNT" -gt 0 ]; then
        break
    else
        echo "❌ Invalid input. Only numbers are allowed."
    fi
done

echo
echo "Generated Password(s):"
echo "----------------------"

for (( i=1; i<=PASS_COUNT; i++ ))
do
    openssl rand -base64 48 \
    | tr -dc 'A-Za-z0-9!@#$%^&*' \
    | head -c "$PASS_LEN"
    echo
done

