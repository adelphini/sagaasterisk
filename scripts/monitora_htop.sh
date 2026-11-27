#!/bin/bash
# =====================================================================
# monitora_htop.sh - Saga Asterisk SCF(TM) InCompany
# Mostra os 5 processos que mais consomem CPU e memória a cada 3 s.
# Uso: ./monitora_htop.sh   (Ctrl+C para sair)
# Dica: o Asterisk aparece como "asterisk"; compare antes e durante as chamadas.
# =====================================================================

INTERVALO=${1:-3}
trap 'echo; echo "Monitoramento encerrado."; exit 0' INT

while true; do
  clear
  echo "====== TOP 5 PROCESSOS POR USO DE CPU ======"
  ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6

  echo ""
  echo "====== TOP 5 PROCESSOS POR USO DE MEMÓRIA ======"
  ps -eo pid,ppid,user,%cpu,%mem,comm --sort=-%mem | head -n 6

  echo ""
  echo "Atualizado em: $(date '+%Y-%m-%d %H:%M:%S')  (a cada ${INTERVALO} s, Ctrl+C para sair)"
  sleep "$INTERVALO"
done
