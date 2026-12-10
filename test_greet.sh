#!/usr/bin/env bash

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1
output=$(mktemp) || exit 1
trap 'rm -f -- "$output"' EXIT

if ! "$script_dir/greet.sh" > "$output"; then
  printf 'Error: greet.sh no terminó correctamente sin argumentos.\n' >&2
  exit 1
fi

if ! printf 'Hello, mundo!\n' | cmp -s - "$output"; then
  printf 'Error: el saludo predeterminado de greet.sh no coincide.\n' >&2
  exit 1
fi

if ! "$script_dir/greet.sh" 'Eduardo' > "$output"; then
  printf 'Error: greet.sh no terminó correctamente con un nombre.\n' >&2
  exit 1
fi

if ! printf 'Hello, Eduardo!\n' | cmp -s - "$output"; then
  printf 'Error: el saludo personalizado de greet.sh no coincide.\n' >&2
  exit 1
fi

if ! "$script_dir/greet.sh" 'María %s' > "$output"; then
  printf 'Error: greet.sh no terminó correctamente con un nombre con espacios.\n' >&2
  exit 1
fi

if ! printf 'Hello, María %%s!\n' | cmp -s - "$output"; then
  printf 'Error: greet.sh no conserva el nombre literalmente.\n' >&2
  exit 1
fi

exit 0
