#!/usr/bin/env bash
# Usage: ./genpass.sh [LENGTH]
# LENGTH defaults to 16. Every password contains at least one lowercase letter,
# one capital letter, one number and one symbol, so LENGTH must be at least 4.
# No character is used twice, up to 81 characters (all the allowed ones). Longer
# passwords have to reuse characters, but never put the same one side by side.

export LC_ALL=C

default_length=16
min_length=4
allowed='A-Za-z0-9!@#$%^&*()_+=?.,:;-'
pool_size=81   # how many characters "allowed" stands for
length=${1-$default_length}

if [[ $# -gt 1 || ! $length =~ ^[1-9][0-9]{0,3}$ || $length -lt $min_length ]]; then
    echo "Usage: $(basename "$0") [LENGTH]   (a number from $min_length to 9999, default $default_length)" >&2
    exit 1
fi

# Print $length random characters, skipping any that were already used.
generate() {
    local password='' used='' char
    while [[ ${#password} -lt $length ]] && IFS= read -r -n 1 char; do
        [[ $used == *"$char"* ]] && continue
        password+=$char
        used+=$char
        # Every allowed character is used up: start over, remembering only the last.
        [[ ${#used} -eq $pool_size ]] && used=$char
    done < <(tr -dc "$allowed" < /dev/urandom 2>/dev/null)
    printf '%s' "$password"
}

# Redraw the whole password until it has every required kind of character;
# this keeps it random, with no predictable positions.
while true; do
    password=$(generate)
    if [[ ${#password} -ne $length ]]; then
        echo "Error: could not read random data" >&2
        exit 1
    fi
    [[ $password == *[a-z]* && $password == *[A-Z]* &&
       $password == *[0-9]* && $password == *[^A-Za-z0-9]* ]] && break
done

printf '%s\n' "$password"
