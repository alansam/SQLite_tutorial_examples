#!/usr/bin/env bash

main() {
  local chooser="$1"
  if [ -z "$chooser" ]; then
    chooser="."
  fi

  java _singles "$chooser"
}

main $@

