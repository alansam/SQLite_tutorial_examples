#!/usr/bin/env bash

main() {
  local chooser="$1"
  if [ -z "$chooser" ]; then
    chooser="."
  fi

  ls . "$chooser" | sort | uniq -u
}

main $@

