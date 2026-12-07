# Risorse FiveM di Peppe7804

Dieci risorse autonome in Lua per chi costruisce mappe, prepara interazioni roleplay o gestisce un server FiveM. I comandi e le istruzioni sono in italiano.

## Installazione

1. Copia in `server-data/resources/` la cartella della risorsa che vuoi usare.
2. Aggiungi `ensure nome_risorsa` a `server.cfg`. Per esempio `ensure peppe_rpmarkers`.
3. Riavvia il server. Digita il comando indicato nella console F8 del gioco o nella console di FXServer, come specificato nella tabella.

Le risorse funzionano senza ESX, QBCore o database.

## Risorse

| Risorsa | Console | Funzione |
|---|---|---|
| [peppe_via](./peppe_via) | F8 | Mostra strada e incrocio. |
| [peppe_distanzawaypoint](./peppe_distanzawaypoint) | F8 | Calcola la distanza in linea d’aria dal segnaposto. |
| [peppe_distanza](./peppe_distanza) | F8 | Misura la distanza tra due punti, sullo stesso client. |
| [peppe_rpmarkers](./peppe_rpmarkers) | F8 | Attiva un marker locale sulla posizione attuale. Ripeti per rimuoverlo. |
| [peppe_bliplocale](./peppe_bliplocale) | F8 | Crea o rimuove un segnalino locale sulla mappa. |
| [peppe_rpcheck](./peppe_rpcheck) | FXServer | Controlla lo stato delle risorse passate come argomenti. |
| [peppe_versionerisorsa](./peppe_versionerisorsa) | FXServer | Legge la versione dichiarata nel manifest di una risorsa. |
| [peppe_dipendenze](./peppe_dipendenze) | FXServer | Elenca le dipendenze dichiarate da una risorsa. |
| [peppe_slot](./peppe_slot) | FXServer | Stampa il numero di giocatori connessi e il limite configurato. |
| [peppe_statirisorse](./peppe_statirisorse) | FXServer | Conta le risorse per stato senza elencarne i nomi. |

## Prima prova su FXServer

- In gioco, esegui `peppe_rpmarkers` per vedere un indicatore ai tuoi piedi. Ripeti il comando per rimuoverlo.
- Nella console del server, esegui `peppe_rpcheck peppe_rpmarkers`. Se entrambe le risorse sono avviate, l’output atteso è `peppe_rpmarkers: started`.

La sintassi Lua 5.4 è verificata. Le prove in gioco e su FXServer sono da eseguire.
