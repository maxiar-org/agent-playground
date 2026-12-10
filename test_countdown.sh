#!/usr/bin/env bash

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1
output=$(mktemp) || exit 1
errors=$(mktemp) || { rm -f -- "$output"; exit 1; }
trap 'rm -f -- "$output" "$errors"' EXIT

if ! "$script_dir/countdown.sh" > "$output"; then
  printf 'Error: countdown.sh no terminó correctamente.\n' >&2
  exit 1
fi

if ! printf '3\n2\n1\n¡Despegue!\n' | cmp -s - "$output"; then
  printf 'Error: la cuenta regresiva por defecto no coincide.\n' >&2
  exit 1
fi

if ! "$script_dir/countdown.sh" 2 > "$output"; then
  printf 'Error: countdown.sh 2 no terminó correctamente.\n' >&2
  exit 1
fi

if ! printf '2\n1\n¡Despegue!\n' | cmp -s - "$output"; then
  printf 'Error: la cuenta regresiva desde 2 no coincide.\n' >&2
  exit 1
fi

for invalid in abc 0 -1 1.5 ''; do
  "$script_dir/countdown.sh" "$invalid" > "$output" 2> "$errors"
  status=$?
  if [[ $status -ne 1 || -s "$output" || ! -s "$errors" ]]; then
    printf 'Error: un argumento inválido debe fallar con código 1 y un error en stderr.\n' >&2
    exit 1
  fi
done

exit 0
