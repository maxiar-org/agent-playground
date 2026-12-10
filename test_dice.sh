#!/usr/bin/env bash

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1
output=$(mktemp) || exit 1
errors=$(mktemp) || { rm -f -- "$output"; exit 1; }
trap 'rm -f -- "$output" "$errors"' EXIT

for faces in default 2 20; do
  args=()
  limit=6
  if [[ "$faces" != default ]]; then
    args=("$faces")
    limit=$faces
  fi
  for (( attempt=0; attempt<30; attempt++ )); do
    if ! "$script_dir/dice.sh" "${args[@]}" > "$output" 2> "$errors"; then
      printf 'Error: dice.sh no terminó correctamente.\n' >&2
      exit 1
    fi
    value=$(cat "$output")
    if [[ ! "$value" =~ ^[1-9][0-9]*$ ]] || (( value > limit )) || [[ -s "$errors" ]]; then
      printf 'Error: el resultado del dado debe estar entre 1 y %s.\n' "$limit" >&2
      exit 1
    fi
  done
done

for invalid in abc 0 1 -1 1.5 ''; do
  "$script_dir/dice.sh" "$invalid" > "$output" 2> "$errors"
  status=$?
  if [[ $status -ne 1 || -s "$output" || ! -s "$errors" ]]; then
    printf 'Error: un argumento inválido debe fallar con código 1 y un error en stderr.\n' >&2
    exit 1
  fi
done

exit 0
