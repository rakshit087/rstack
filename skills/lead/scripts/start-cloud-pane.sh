#!/bin/sh
# Start cloud workers whose questions a person must answer, one pane for each.
# Usage: start-cloud-pane.sh folder brief-file [folder brief-file] ...
# The first pane opens to the right of this one, the others below it. Works in
# tmux, herdr and rex. Waits up to an hour, then prints each folder and its link.
# This never answers a question. Exits 69 if no multiplexer is found, 2 on timeout.
link='https://claude\.ai/code/[A-Za-z0-9_-]*'

if [ "$1" = "--run" ]; then # inside the new pane: folder, brief, log
  cd "$2" || exit 1
  # The first line keeps a brief that starts with a dash from being read as an option.
  BRIEF=$(printf 'Your task:\n'; cat "$3"); export BRIEF
  CCR_FORCE_BUNDLE=1; export CCR_FORCE_BUNDLE
  while :; do
    case $(uname) in
      Linux) script -q -c 'claude --cloud "$BRIEF"' "$4" ;;
      *) script -q "$4" claude --cloud "$BRIEF" ;;
    esac
    grep -q "$link" "$4" && break
    printf 'No worker was started. Press Enter to try again, or close this pane.\n'
    read -r _ || exit 1
  done
  echo "The worker runs in the cloud. You can close this pane."
  exit 0
fi

[ $# -ge 2 ] && [ $(($# % 2)) -eq 0 ] || { echo "usage: $0 folder brief-file ..." >&2; exit 64; }
self=$(cd "$(dirname "$0")" && pwd)/$(basename "$0")
quote() { printf "'%s'" "$(printf %s "$1" | sed "s/'/'\\\\''/g")"; }
id() { sed -n "s/.*\"$1\": *\"\([^\"]*\)\".*/\1/p" | head -1; }

# Opens a pane that runs $3 in folder $2, to the right, or below pane $1. Prints its id.
# The innermost multiplexer comes first, for one that runs inside another.
open_pane() {
  if [ -n "$TMUX" ]; then
    way=-h; [ -n "$1" ] && way=-v
    tmux split-window -d $way -t "${1:-$TMUX_PANE}" -c "$2" -P -F '#{pane_id}' "$3"
  elif [ "$HERDR_ENV" = 1 ]; then
    way=right; [ -n "$1" ] && way=down
    pane=$(herdr pane split "${1:-$HERDR_PANE_ID}" --direction $way --cwd "$2" --no-focus | id pane_id)
    [ -n "$pane" ] && herdr pane run "$pane" "$3" >/dev/null && echo "$pane"
  elif [ -n "$REX_BLOCK" ]; then
    way=right; [ -n "$1" ] && way=below
    rex split -b "${1:-$REX_BLOCK}" --split=$way -c "$2" --focus=false --keep-open --json -- sh -c "$3" |
      tr -d '\n' | sed -n 's/.*"block_ids": *\[ *"\([^"]*\)".*/\1/p'
  fi
}

[ -n "$TMUX$REX_BLOCK" ] || [ "$HERDR_ENV" = 1 ] || { echo "no tmux, herdr or rex here" >&2; exit 69; }
logs=$(mktemp -d) || exit 73
last= n=0
while [ $# -gt 0 ]; do
  folder=$(cd "$1" && pwd) && brief=$(cd "$(dirname "$2")" && pwd)/$(basename "$2") && [ -f "$brief" ] ||
    { echo "cannot read $1 or $2" >&2; exit 66; }
  n=$((n + 1)); echo "$folder" >"$logs/$n.folder"; : >"$logs/$n.log"
  last=$(open_pane "$last" "$folder" "sh $(quote "$self") --run $(quote "$folder") $(quote "$brief") $(quote "$logs/$n.log")")
  [ -n "$last" ] || { echo "could not open a pane for $folder" >&2; exit 70; }
  shift 2
done

end=$(($(date +%s) + 3600))
for folder in "$logs"/*.folder; do
  log=${folder%.folder}.log
  until grep -q "$link" "$log"; do
    [ "$(date +%s)" -lt "$end" ] || { echo "TIMEOUT: no worker for $(cat "$folder")"; exit 2; }
    sleep 3
  done
  echo "$(cat "$folder") $(grep -o "$link" "$log" | head -1)"
done
