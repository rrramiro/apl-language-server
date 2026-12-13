#!/usr/bin/env bash
# Build build/apl-language-server.dws from a shell: open this project with Cider
# (imported, not linked) and run #.LS.Build, which cider.config names as "make".
# Needs Dyalog 19.0 or later with Cider and Tatin activated once: ]Activate all
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
DYALOG=${DYALOG_EXE:-dyalog}

out=$("$DYALOG" -b -s 2>&1 <<EOF
⎕PW←500 ⋄ {0::⎕OFF 1⊣⎕←'BUILD FAILED: ',⎕DMX.(EM,' ',Message) ⋄ 9≠⎕SE.⎕NC'Cider':⎕OFF 1⊣⎕←'BUILD FAILED: Cider is not active; run ]Activate all in a Dyalog session' ⋄ p←⎕SE.Cider.CreateOpenParms'' ⋄ p.(folder batch importFlag)←'$PWD' 1 1 ⋄ _←⎕SE.Cider.OpenProject p ⋄ #.LS.Build ⋄ ⎕OFF 0}⍬
EOF
) && rc=0 || rc=$?
grep -E '^(Built|BUILD FAILED|Saving)' <<<"$out" || printf '%s\n' "$out"
exit $rc
