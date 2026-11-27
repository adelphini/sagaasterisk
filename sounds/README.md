# sounds/ — áudios do Asterisk

Áudios usados na capacitação **Saga Asterisk SCF™ InCompany**. A pasta inteira vai para `/var/lib/asterisk/sounds/` com `scripts/instalar-audios.sh`.

Cada pasta tem o nome do idioma usado no `language=` do ramal. Dentro dela, `hours/` (hora certa) e `ivr/` (URA) seguem o mesmo padrão em todos os idiomas, por isso `Playback(hours/19)` ou `Playback(ivr/welcomeivr)` tocam no idioma do ramal com o mesmo plano de discagem.

| Pasta | Idioma / conteúdo | Licença / origem |
|---|---|---|
| `pt_BR/` | Português do Brasil | LGPL-2.1 — locução de Nina Fideles, Radioagência NP (veja `pt_BR/contact-recording.txt`) |
| `pt_BR/hours/` | Hora certa: `HH` (hora), `HHf` (em ponto), `MMm` (e N minutos) | Material da Saga |
| `pt_PT/` | Português de Portugal | Material da Saga |
| `pt_PT/hours/`, `es/hours/`, `en/hours/` | Hora certa no mesmo padrão, gerada com edge-tts (vozes pt-PT-RaquelNeural, es-AR-ElenaNeural, en-US-JennyNeural); o texto de cada arquivo está em `LEIA-ME-textos.csv` | Material da Saga (gerado) |
| `pt_PT/hours-numeros/` | Conjunto antigo de números (0–59, "e", "hours", "minutes"), não usado pelo curso | Material da Saga |
| `es/` | Espanhol | CC BY-SA 2.5 ES — Alberto Sagredo Castro / voipnovatos.es (os arquivos `leeme.txt` e `licenciadeuso.txt` devem acompanhar os áudios) |
| `es_AR/` | Espanhol da Argentina (o que faltar aqui o Asterisk busca em `es/`) | Material da Saga |
| `en/` | Inglês (pacotes oficiais do Asterisk) + `hours/` e `ivr/` | Pacotes oficiais do Asterisk — veja os arquivos `LICENSE-*` e `CREDITS-*` |
| `<idioma>/ivr/` | Prompts de URA de exemplo da Saga (19 por idioma) | Material da Saga |

> **edge-tts:** não é uma ferramenta oficial da Microsoft (GPL-3.0) e usa um serviço online. Os áudios gerados ficam no repositório; não é preciso gerá-los de novo.

Ao redistribuir, mantenha os arquivos de licença e créditos de cada pasta.
