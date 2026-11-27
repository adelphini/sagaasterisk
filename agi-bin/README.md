# agi-bin/ — scripts AGI dos exemplos de aula

| Arquivo | O que faz |
|---|---|
| `phpagi.php`, `phpagi-asmanager.php`, `phpagi-fastagi.php` | Biblioteca **PHPAGI** (código de terceiros; mantenha os cabeçalhos de licença) |
| `lg-agi_funcs.php`, `lg-horas.php` | Funções de log e hora certa via AGI |
| `psa.agi`, `pse.agi` | Gravam no banco de dados as notas de pesquisa de satisfação (atendimento e serviço) |
| `carrierControl.agi`, `carrierCost.agi`, `carrierCost.php` | Controle e custo de chamadas por operadora (roteamento de menor custo) |

Os scripts PHP precisam do PHP no servidor (`apt install -y php-cli php-mysql`).

## Banco de dados: senha fora do código

Os scripts leem as credenciais de **variáveis de ambiente**. Nunca escreva a senha no arquivo:

| Variável | Padrão |
|---|---|
| `SAGA_DB_HOST` | `localhost` |
| `SAGA_DB_NAME` | `pbxip` |
| `SAGA_DB_USER` | `asterisk` |
| `SAGA_DB_PASS` | `TROQUE_A_SENHA` |

Com o Asterisk rodando pelo systemd, defina-as com `systemctl edit asterisk`:

```
[Service]
Environment=SAGA_DB_USER=asterisk
Environment=SAGA_DB_PASS=uma-senha-forte
```

## Instalação

```
cp agi-bin/* /var/lib/asterisk/agi-bin/
chown asterisk:asterisk /var/lib/asterisk/agi-bin/*
chmod 750 /var/lib/asterisk/agi-bin/*.agi /var/lib/asterisk/agi-bin/*.php
```

## Antes de publicar um script aqui

- [ ] Sem senhas, tokens, chaves de API ou strings de conexão com senha
- [ ] Sem IPs, domínios ou nomes de clientes reais
- [ ] Sem dados pessoais (telefones, nomes, CPF)
