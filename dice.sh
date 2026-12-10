#!/usr/bin/env bash

export LC_ALL=C
n=${1-6}

if [[ ! "$n" =~ ^[0-9]+$ ]]; then
  printf 'Error: N debe ser un entero mayor o igual a 2.\n' >&2
  exit 1
fi

# Normalizar ceros iniciales sin convertir N a un entero de tamaño limitado.
while [[ ${#n} -gt 1 && "$n" == 0* ]]; do
  n=${n#0}
done
if [[ "$n" == 0 || "$n" == 1 ]]; then
  printf 'Error: N debe ser un entero mayor o igual a 2.\n' >&2
  exit 1
fi

# Muestrear dígitos y rechazar resultados fuera del rango evita desbordamientos.
while :; do
  value=
  for (( digit=0; digit<${#n}; digit++ )); do
    random=$RANDOM
    while (( random >= 32760 )); do
      random=$RANDOM
    done
    value+=$(( random % 10 ))
  done
  [[ "$value" > "$n" ]] && continue
  while [[ ${#value} -gt 1 && "$value" == 0* ]]; do
    value=${value#0}
  done
  if [[ "$value" != 0 ]]; then
    printf '%s\n' "$value"
    exit 0
  fi
done
