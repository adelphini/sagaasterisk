<div align="center">

# SAGA ASTERISK SCF™

### O conteúdo oficial de laboratório da capacitação profissional **Saga Asterisk SCF™ InCompany**

**Asterisk não é um produto de prateleira. É um framework.**
**O limite do PBX que você constrói é o seu conhecimento.**

[![Debian 13](https://img.shields.io/badge/Debian-13%20trixie-A81D33?logo=debian&logoColor=white)](https://www.debian.org/releases/trixie/)
[![Certified Asterisk 22.8](https://img.shields.io/badge/Certified%20Asterisk-22.8-F68F1E)](https://downloads.asterisk.org/pub/telephony/certified-asterisk/)
[![PJSIP](https://img.shields.io/badge/canal-PJSIP-420142)](#o-que-tem-aqui)
[![Áudios pt--BR · es](https://img.shields.io/badge/%C3%A1udios-pt--BR%20%C2%B7%20es-009C3B)](sounds/)
[![Licença GPL-3.0](https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-blue)](LICENSE)

**[Blog do instrutor — delphini.tel](https://www.delphini.tel/)** · **[Academia Saper](https://www.saper.tec.br/academy)**

</div>

---

## Faça o seu Asterisk falar português — em minutos

Este repositório reúne **os arquivos de configuração, os áudios em português do Brasil, as músicas de espera e os scripts** usados em sala de aula na **Saga Asterisk SCF™ InCompany**, a capacitação profissional em Asterisk da **[Academia Saper](https://www.saper.tec.br/academy)**.

Tudo aqui foi preparado para a plataforma do curso — **Debian 13 + Certified Asterisk 22.8** — e segue os mesmos nomes, ramais e contextos do material da Saga. Clonou, instalou, ligou: o seu PBX atende em português.

```bash
git clone https://github.com/adelphini/sagaasterisk.git /usr/src/sagaasterisk
/usr/src/sagaasterisk/scripts/instalar-audios.sh
```

## Por que "Asterisk SCF"?

**SCF = Scalable Communications Framework.** Na Saga, o Asterisk é tratado como ele realmente é: um conjunto de blocos de construção — canais, codecs, aplicações, dialplan, AMI, AGI, ARI — com os quais **você** projeta um PBX IP sob medida.

| | |
|---|---|
| **Framework** | Você escreve o `pjsip.conf` e o `extensions.conf` e entende cada linha |
| **Communications** | Voz, vídeo, conferência, correio de voz, URA, filas e integrações |
| **Scalable** | De dois ramais a várias filiais, sem trocar de plataforma |

## A capacitação Saga Asterisk SCF™ InCompany

| Bloco | Conteúdo |
|---|---|
| **Laboratório pré-encontro** · 8 h · autodidático | Debian 13, linha de comando, IP fixo, compilação do Certified Asterisk 22.8, áudios em português e primeiras chamadas |
| **Encontro 1** · 4 h · ao vivo | Telefonia, PBX e a comutação dentro do dialplan; ramais PJSIP |
| **Encontro 2** · 4 h · ao vivo | Troncos SIP e IAX2, padrões de discagem e classes de acesso |
| **Encontro 3** · 4 h · ao vivo | Correio de voz, diretório, conferência (ConfBridge) e URA |
| **Encontro 4** · 4 h · ao vivo | Sub-rotinas, solução de problemas e o Asterisk como plataforma |
| **Laboratório bônus** · pós-curso | URA humanizada com reconhecimento de voz, IA e voz neural |

**24 horas · em português do Brasil e em espanhol · turmas fechadas para empresas (InCompany).**

**Quer levar a Saga para a sua equipe? → [Academia Saper](https://www.saper.tec.br/academy)**

## O que tem aqui

```
sagaasterisk/
├── asterisk/              Configurações da Saga (/etc/asterisk)
│   ├── pjsip.conf         Ramais 6001 e 6002 com modelos (!) e language=pt_BR
│   ├── extensions.conf    Contexto internal + testes 9000 a 9003
│   ├── modules.conf       O mínimo para o Asterisk iniciar
│   ├── logger.conf        Log em /var/log/asterisk/messages.log
│   ├── musiconhold.conf   Classes de música de espera
│   ├── voicemail.conf     Caixas postais de exemplo
│   └── confbridge.conf    Sala de conferência com PIN
├── sounds/                Áudios por idioma (pt_BR, pt_PT, es, es_AR, en), cada um com hours/ e ivr/
├── moh-br/               Músicas de espera (padrao, espera)
├── moh-es/               Músicas de espera da classe es
├── agi-bin/               Scripts AGI dos exemplos de aula
├── scripts/               instalar-audios.sh, criar_ramal_pjsip.sh, monitora_htop.sh
├── debian/                bashrc do instrutor e exemplo de IP fixo (interfaces)
└── extras/hora-certa/     Hora certa no extensions.conf e em Lua
```

## Comece agora

1. **Instale os áudios e a música de espera**

   ```bash
   su -
   apt install -y git rsync
   git clone https://github.com/adelphini/sagaasterisk.git /usr/src/sagaasterisk
   /usr/src/sagaasterisk/scripts/instalar-audios.sh
   ```

2. **Use as configurações da Saga** (faça uma cópia das suas antes)

   ```bash
   cp -a /etc/asterisk /root/etc-asterisk.bak
   cp /usr/src/sagaasterisk/asterisk/*.conf /etc/asterisk/
   chown asterisk:asterisk /etc/asterisk/*.conf
   vim /etc/asterisk/pjsip.conf        # TROQUE AS SENHAS
   systemctl restart asterisk
   ```

3. **Ligue para 9000** de um ramal registrado e ouça o seu Asterisk falar português. Ligue para **9003** e ouça a hora certa.

> **Segurança:** as senhas de `pjsip.conf` são de exemplo. Troque todas antes de colocar o servidor em rede. Um PBX com senha fraca é alvo de fraude em poucas horas.

## Sobre o instrutor

**Profº. Espª. Delphini, Angelo** — Head de Treinamento Corporativo da Academia Saper. Trabalha com Asterisk desde 2001 e é o **revisor da tradução para o português** do livro *Asterisk: Guia Definitivo – Telefonia de código aberto para empresas* (O'Reilly/Novatec).

Certificações Digium/Sangoma (dCAA, dSSE, dCSE-C, dCSP), Elastix Certified Engineer, Certified Telecommunications Analyst e especialização em Sistemas de Telecomunicações.

**Artigos, dicas e novidades de telefonia IP: [delphini.tel](https://www.delphini.tel/)**

---

## En español

Este repositorio reúne los archivos de configuración, los audios, la música en espera y los scripts usados en la capacitación profesional **Saga Asterisk SCF™ InCompany**, sobre **Debian 13 + Certified Asterisk 22.8**. El curso también se dicta en español. Información y grupos para empresas: **[Academia Saper](https://www.saper.tec.br/academy)** · Blog del instructor: **[delphini.tel](https://www.delphini.tel/)**.

---

## Licenças e marcas

- Configurações e scripts deste repositório: **GPL-3.0** ([LICENSE](LICENSE)).
- Áudios de `sounds/`: licença de cada idioma em [sounds/README.md](sounds/README.md) (pt_BR: **LGPL-2.1**, Nina Fideles – Radioagência NP; es: **CC BY-SA 2.5 ES**, voipnovatos.es).
- Músicas de espera: licenças em [moh-br/README.md](moh-br/README.md).
- O **Livro da Saga** (tradução autorizada do *Asterisk Professional Webinar Workbook* da Sangoma) é de uso exclusivo dos participantes da capacitação e **não** faz parte deste repositório.

Asterisk® e Digium® são marcas registradas da Sangoma Technologies Corporation. Saga Asterisk SCF™ InCompany é o nome de uma capacitação da Academia Saper; o termo "Asterisk SCF" é usado com finalidade didática e não designa um produto diferente do Asterisk oficial. Debian é marca registrada da Software in the Public Interest, Inc. A Academia Saper não é afiliada à Sangoma Technologies.

<div align="center">

**Saga Asterisk SCF™ InCompany** · **[Academia Saper](https://www.saper.tec.br/academy)** · **[delphini.tel](https://www.delphini.tel/)**

</div>
