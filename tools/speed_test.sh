#!/bin/bash
# speed_test.sh "what is different this time" - runs speed_test.ps1 and adds the result to LIB_DEV/speed_tests.tsv.
# Do it with nothing else busy, and again with one thing changed (Priority Tube open or closed): compare.
here=$(cd "$(dirname "$0")/.." && pwd); log=$here/speed_tests.tsv; now=$(date '+%Y-%m-%d %H:%M')
cp "$here/tools/speed_test.ps1" /mnt/c/LIB_MCP/speed_test.ps1      # from C:, so Windows does not ask about a network script
[ -f "$log" ] || printf 'when\tnote\twhat\tms\tmore\n' > "$log"
cd /mnt/c
add() { printf '%s\t%s\t%s\t%s\n' "$now" "$note" "$1" "$2" | tee -a "$log"; }
note=$1
for i in 1 2 3; do      # first without PowerShell: when Windows is stuck, that may never start (23 Dec: no line in 7 minutes)
   a=$(date +%s%N); timeout 60 cmd.exe /c ver >/dev/null 2>&1 </dev/null; add "start a program from WSL ($i)" $(( ($(date +%s%N)-a)/1000000 ))
done
a=$(date +%s%N)
timeout "${LIMIT:-180}" powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'C:\LIB_MCP\speed_test.ps1' </dev/null 2>&1 | tr -d '\r' | while IFS= read -r l; do
   printf '%s\t%s\t%s\n' "$now" "$1" "$l" | tee -a "$log"
done
add "the PowerShell and Explorer part (180000 = it never came to an end)" $(( ($(date +%s%N)-a)/1000000 ))
