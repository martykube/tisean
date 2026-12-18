#!/bin/sh
# The version line: this repository, and the date and commit of the source.
# The date and commit come from git, or, in a tarball made by git archive (as
# GitHub's are), from the file VERSION, where git archive has filled them in.
# Uncommitted changes add "modified"; with neither git nor a filled-in VERSION
# the version says "unknown".
#   sh version.sh            the line
#   sh version.sh --c        a C header that defines TISEAN_VERSION
#   sh version.sh --fortran  a Fortran subroutine tsnver() that prints it and stops
dir=$(cd "$(dirname "$0")" && pwd)
v=$(sed -n 1p "$dir/VERSION")
case $v in
  *'$Format:'*)
    c=unknown
    # only this source tree's own repository, not one it happens to sit in
    if [ "$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null)" = "$dir" ]; then
      c=$(git -C "$dir" log -1 --format='%cs %h' 2>/dev/null) || c=unknown
      git -C "$dir" diff --quiet HEAD 2>/dev/null || c="$c modified"
    fi
    v=$(printf '%s\n' "$v" | sed "s/[$]Format:[^$]*[$]/$c/") ;;
esac
case $1 in
  --c) printf '#define TISEAN_VERSION "%s"\n' "$v" ;;
  --fortran)
    # FORTRAN 77: statements in columns 7-72, so the line goes in pieces on
    # continuation lines
    printf '%s\n' "$v" | awk '{
      print "      subroutine tsnver()"
      print "c the version, written by version.sh; prints it and stops"
      print "      write(istdout(),'"'"'(a)'"'"')"
      s = $0; sep = ""
      while (length(s) > 0) { printf "     .%s\"%s\"\n", sep, substr(s, 1, 50); s = substr(s, 51); sep = "//" }
      print "      stop"
      print "      end"
    }' ;;
  *) printf '%s\n' "$v" ;;
esac
