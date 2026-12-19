#!/usr/bin/env zsh

set -e
set -o pipefail
set -u


INDEX_URL='https://kapeli.com/feeds/zzz/user_contributed/build/index.json'

usage() {
  cat <<EOS
fetch-feeds.zsh [options]

download XML feeds for Dash user-contributed docsets.

Usage:
    fetch-feeds.zsh [-v]
    fetch-feeds.zsh -h

Options:
    -v      debug mode
    -h      show this help message and exit
EOS
}

while getopts ":hv" opt; do
  case $opt in
    v) set -x;;
    h) usage; exit 0;;
   \?) echo "invalid option: -$OPTARG" >&2; exit 1;;
  esac
done
shift $((OPTIND-1))

