#!/usr/bin/env zsh

greet() {
  local name=$1
  if [[ -n $name ]]; then
    print "hello $name"
  elif (( $# == 0 )); then
    print "hello"
  else
    print "?"
  fi
}

for f in *.txt; do
  while read -r line; do
    print $line
  done < $f
done

case $1 in
  start)
    greet world
    ;;
  *)
    print usage
    ;;
esac

files=(
  a.txt
  b.txt
)
