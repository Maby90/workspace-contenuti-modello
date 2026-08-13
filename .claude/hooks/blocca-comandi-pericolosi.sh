#!/bin/bash
# Rifiuta i due comandi che non si tornano indietro:
# la spinta forzata, che sovrascrive la storia su GitHub,
# e la cancellazione ricorsiva, che non passa dal cestino.
#
# Sta dentro il repository, quindi vale anche nelle sessioni in cloud
# e nelle automazioni, non solo su questo Mac.

COMANDO=$(jq -r '.tool_input.command // empty')

nega() {
  jq -n --arg m "$1" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: $m
    }
  }'
  exit 0
}

# Il filtro guarda solo il comando che sta per partire, non tutto il testo.
# Senza questa distinzione blocca anche un salvataggio il cui messaggio
# nomina il comando, e succede al primo tentativo.
PRIMA_PARTE=$(printf '%s' "$COMANDO" | sed -n '1p' | cut -c1-120)

case "$PRIMA_PARTE" in
  "git push"*|*"&& git push"*|*"; git push"*)
    case "$PRIMA_PARTE" in
      *"--force-with-lease"*) ;;
      *"--force"*|*" -f "*)
        nega "Spinta forzata bloccata: sovrascrive salvataggi che potrebbero non essere in locale. Guarda cosa c'e' sul remoto, poi semmai usa --force-with-lease." ;;
    esac ;;
esac

case "$PRIMA_PARTE" in
  "rm -rf"*|"rm -fr"*|*"&& rm -rf"*|*"; rm -rf"*|*"| xargs rm -rf"*)
    nega "Cancellazione ricorsiva bloccata: non passa dal cestino. Sposta in una cartella di scarto e guarda cosa contiene." ;;
esac

exit 0
