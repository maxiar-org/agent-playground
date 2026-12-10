#!/usr/bin/env bash

n=${1-3}

if [[ ! "$n" =~ ^[1-9][0-9]*$ ]]; then
  printf 'Error: N debe ser un entero positivo.\n' >&2
  exit 1
fi

while (( n > 0 )); do
  printf '%s\n' "$n"
  (( n-- ))
done

printf '¡Despegue!\n'
