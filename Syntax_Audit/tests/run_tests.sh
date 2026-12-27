#!/bin/bash
# tests the stack without a window, on a copy of this folder: nothing real is written
here=$(cd "$(dirname "$0")/.." && pwd)
for engine in beyond lc963; do
  work=$(mktemp -d)
  mkdir -p "$work/LIB_DEV" "$work/LIB_LLMIN/LIB_DEV"
  cp -r "$here" "$work/LIB_DEV/Syntax_Audit"
  echo "earlier line" > "$work/LIB_LLMIN/LIB_DEV/TELL_CLAUDE.txt"
  sed "s#@WORK@#$work#g" "$here/tests/t_stack.txt" > "$work/t_stack.txt"
  SYNTAX_AUDIT_PROJECTS=$(cd "$here/../.." && pwd) python3 -I ~/projects/OXT-BEYOND/tests/oxt_headless.py --engine $engine "$work/t_stack.txt"
  rm -rf "$work"
done
