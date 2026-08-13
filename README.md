# Il tuo archivio di lavoro

Questo e' lo scheletro descritto nella guida a GitHub per chi non scrive
codice. Contiene la struttura, le automazioni e i blocchi di sicurezza gia'
scritti: quello che manca sei tu.

## I primi tre passi

**Uno. Aprilo con Claude.** Nell'applicazione Claude, scheda Code, scegli
questa cartella come cartella del progetto. Poi chiedi:

> Guarda com'e' fatto questo archivio e spiegami, cartella per cartella, cosa
> ci va dentro e cosa succede se la lascio vuota.

**Due. Riempi il CLAUDE.md.** E' il file che Claude legge a ogni sessione,
ovunque giri. Dentro ci sono le domande, con un esempio per ognuna. Chiedi:

> Fammi le domande del CLAUDE.md una alla volta, e riempilo con le mie
> risposte. Se una risposta e' vaga, insisti prima di scriverla.

**Tre. Accendi le automazioni.** Servono la Claude GitHub App installata sul
tuo archivio e un segreto chiamato `CLAUDE_CODE_OAUTH_TOKEN`. La guida spiega
tutti e due i passaggi.

## Cosa c'e' dentro

| cartella o file | a cosa serve |
|---|---|
| `CLAUDE.md` | le regole che Claude legge ogni volta |
| `REVIEW.md` | cosa segnalare quando ti rilegge il lavoro |
| `.gitignore` | cosa non deve entrare mai, chiavi comprese |
| `.claude/settings.json` | dice a Claude di eseguire i blocchi |
| `.claude/hooks/` | il blocco che rifiuta i comandi senza ritorno |
| `.github/workflows/claude.yml` | risponde alla parola di richiamo nelle segnalazioni |
| `.github/workflows/manutenzione-settimanale.yml` | il lunedi' controlla cosa e' rimasto a meta' |
| `catalogo/` | lo scheletro per distribuire le tue skill |
| `context/` | chi sei, come scrivi, gli esempi |
| `outputs/` | il lavoro prodotto |
| `skills/` | i tuoi automatismi |
| `wiki/` | quello che impari e non vuoi ridire |

## Il blocco e' gia' attivo

`.claude/settings.json` e il file dentro `.claude/hooks/` rifiutano le spinte
forzate e le cancellazioni ricorsive prima che partano. Stando nell'archivio
valgono anche dalle sessioni in cloud, non solo sul tuo computer.

Per provarlo, chiedi a Claude di fare una spinta forzata: deve rifiutarsi.

## Le due automazioni restano ferme

Partono solo quando ci sono la GitHub App e il segreto. Fino ad allora i due
file sono testo fermo, e non consumano niente.
