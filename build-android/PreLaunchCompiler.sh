#!/bin/bash

soname_arg="-Wl,-soname,"
filtered_args=()

#echo "$*"

for arg in "$@"; do
   if [[ $arg != $soname_arg* ]]; then
      filtered_args+=("$arg")
   else
      filtered_args+=(${arg%%".so"*}.so)
   fi
done

exec "${filtered_args[@]}"
