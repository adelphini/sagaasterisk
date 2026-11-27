#!/bin/bash
# =====================================================================
# instalar-audios.sh - Saga Asterisk SCF(TM) InCompany
# Instala os audios e as musicas de espera deste repositorio no Asterisk.
# Equivale ao LAB05, sem precisar do pacote Asterisk_Sounds.tar.gz.
#
# A pasta sounds/ vai inteira para /var/lib/asterisk/sounds/. Cada idioma
# tem a sua pasta com o nome que o Asterisk usa no "language=" do ramal:
#   pt_BR  portugues do Brasil      (+ pt_BR/hours, pt_BR/ivr)
#   pt_PT  portugues de Portugal    (+ pt_PT/hours, pt_PT/ivr)
#   es     espanhol                 (+ es/hours,    es/ivr)
#   en     ingles: so hours e ivr   (os audios oficiais vem do menuselect)
# Assim, Playback(hours/19) ou Playback(ivr/welcomeivr) tocam no idioma
# do ramal, com o mesmo plano de discagem.
#
# Uso (como root):
#   git clone --depth 1 https://github.com/adelphini/sagaasterisk.git /usr/src/sagaasterisk
#   /usr/src/sagaasterisk/scripts/instalar-audios.sh
# =====================================================================
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "Execute como root: su - e depois $0"; exit 1; }
command -v rsync >/dev/null || apt install -y rsync

REPO=$(cd "$(dirname "$0")/.." && pwd)
SONS=/var/lib/asterisk/sounds
MOH=/var/lib/asterisk/moh

FILTRO=$(mktemp); trap 'rm -f "$FILTRO"' EXIT
printf '%s\n' '+ */' '+ *.gsm' '+ *.wav' '+ *.sln' '+ *.sln16' '+ *.ulaw' '+ *.alaw' \
              '+ *.g722' '+ *.g723' '+ *.g729' '- *' > "$FILTRO"

copiar() { mkdir -p "$2"; rsync -a -m --filter="merge $FILTRO" "$1/" "$2/"; echo "  $1 -> $2"; }

echo "Audios:"
copiar "$REPO/sounds" "$SONS"

echo "Musicas de espera:"
copiar "$REPO/moh-br/padrao" "$MOH"
copiar "$REPO/moh-br/espera" "$MOH/espera"
copiar "$REPO/moh-es"        "$MOH/es"

if [ -f /etc/asterisk/musiconhold.conf ] && ! grep -q '^\[espera\]' /etc/asterisk/musiconhold.conf; then
  cp -a /etc/asterisk/musiconhold.conf "/etc/asterisk/musiconhold.conf.$(date +%Y%m%d-%H%M)"
  echo "Copia de seguranca do musiconhold.conf existente criada."
fi
grep -q '^\[espera\]' /etc/asterisk/musiconhold.conf 2>/dev/null || {
  cp "$REPO/asterisk/musiconhold.conf" /etc/asterisk/
  echo "Instalado /etc/asterisk/musiconhold.conf da Saga (classes default, espera, es)"
}

chown -R asterisk:asterisk "$SONS" "$MOH" /etc/asterisk/musiconhold.conf
systemctl restart asterisk
sleep 3
asterisk -rx "core show sound vm-intro"
asterisk -rx "core show sound hours/19"
asterisk -rx "moh show classes"
echo "Pronto. Use language=pt_BR, pt_PT, es ou en no endpoint do ramal."
