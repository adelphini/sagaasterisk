# Hora certa (130)

A mesma hora certa em duas linguagens de dialplan, usando os áudios de `sounds/hours` (instalados em `/var/lib/asterisk/sounds/pt_BR/hours`):

- `Hora_130.txt` — no `extensions.conf`, com `STRFTIME` e `ExecIf`
- `Hora_130.lua` — no `extensions.lua` (módulo `pbx_lua`; compile o Asterisk com `liblua5.4-dev` e habilite `pbx_lua` no `menuselect`)
