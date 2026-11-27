#!/bin/bash
# =====================================================================
# criar_ramal_pjsip.sh - Saga Asterisk SCF(TM) InCompany
# Gera um ramal PJSIP completo (aor + auth + endpoint) no mesmo padrão do
# "pjsip.conf completo da Saga" (Livro da Saga, seção 3.4). Não depende
# de modelos (templates) já existentes no pjsip.conf.
#
# Uso:  sudo ./criar_ramal_pjsip.sh
#
# Cada ramal vira um arquivo em /etc/asterisk/ramais_pjsip/<ramal>.conf.
# Uma única vez, inclua a pasta no final do /etc/asterisk/pjsip.conf:
#     #include ramais_pjsip/*.conf
# O transporte "transport-udp" precisa existir no pjsip.conf (Livro, 3.4).
# =====================================================================
set -u

if [[ -w /etc/asterisk ]]; then
    PASTA_RAMAIS="/etc/asterisk/ramais_pjsip"
else
    PASTA_RAMAIS="./ramais_pjsip"
    echo "Sem permissão em /etc/asterisk: os arquivos serão gerados em $PASTA_RAMAIS"
    echo "(rode com sudo para gravar direto no Asterisk)"
fi
mkdir -p "$PASTA_RAMAIS"

# ---- Perguntas ------------------------------------------------------
read -rp "Número do ramal (ex.: 6003): " RAMAL
if ! [[ "$RAMAL" =~ ^[0-9]{2,8}$ ]]; then
    echo "Ramal inválido: use só dígitos (2 a 8)."; exit 1
fi

ARQUIVO="$PASTA_RAMAIS/${RAMAL}.conf"
if [[ -e "$ARQUIVO" ]]; then
    echo "O ramal $RAMAL já existe em $ARQUIVO. Nada foi alterado."; exit 1
fi

read -rp "Nome do usuário (ex.: João Silva): " NOME
NOME=${NOME:-Ramal $RAMAL}

read -rsp "Senha do ramal (Enter = gerar uma senha forte): " SENHA; echo
if [[ -z "$SENHA" ]]; then
    SENHA=$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 16)
    echo "Senha gerada: $SENHA   (anote para configurar o softphone)"
elif [[ ${#SENHA} -lt 8 ]]; then
    echo "Senha muito curta: use pelo menos 8 caracteres."; exit 1
fi

read -rp "Contexto do dialplan [internal]: " CONTEXTO
CONTEXTO=${CONTEXTO:-internal}

read -rp "Grupo de captura (ex.: engenharia) [geral]: " GRUPO
GRUPO=${GRUPO:-geral}

# ---- Arquivo do ramal -----------------------------------------------
cat > "$ARQUIVO" <<EOT
; Ramal ${RAMAL} - ${NOME}
; Gerado por criar_ramal_pjsip.sh em $(date '+%d/%m/%Y %H:%M')

[${RAMAL}]
type=aor
max_contacts=1
remove_existing=yes
qualify_frequency=30

[${RAMAL}]
type=auth
auth_type=digest
username=${RAMAL}
password=${SENHA}

[${RAMAL}]
type=endpoint
transport=transport-udp
context=${CONTEXTO}
disallow=all
allow=ulaw,alaw,g722
direct_media=no
rtp_symmetric=yes
force_rport=yes
rewrite_contact=yes
allow_subscribe=yes
language=pt_BR
auth=${RAMAL}
aors=${RAMAL}
callerid="${NOME}" <${RAMAL}>
mailboxes=${RAMAL}@default
voicemail_extension=${RAMAL}
named_call_group=${GRUPO}
named_pickup_group=${GRUPO}
EOT

chmod 640 "$ARQUIVO"
id asterisk >/dev/null 2>&1 && chown asterisk:asterisk "$ARQUIVO" 2>/dev/null

echo "Ramal ${RAMAL} criado em ${ARQUIVO}"

if ! grep -qs '^#include ramais_pjsip/\*\.conf' /etc/asterisk/pjsip.conf; then
    echo "Lembrete: inclua no final do /etc/asterisk/pjsip.conf a linha:"
    echo "    #include ramais_pjsip/*.conf"
fi
echo "Para ativar:  asterisk -rx \"module reload res_pjsip.so\""
echo "Para conferir: asterisk -rx \"pjsip show endpoint ${RAMAL}\""
echo "Não esqueça a caixa postal ${RAMAL} no voicemail.conf e a extensão no dialplan."
