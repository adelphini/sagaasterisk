# moh/ — músicas de espera (Music On Hold)

A pasta `moh/` vai inteira para `/var/lib/asterisk/moh/` (`scripts/instalar-audios.sh`).
Há uma pasta por idioma (`br`, `es`) e, dentro dela, uma pasta por classe do `asterisk/musiconhold.conf`.

| Pasta | Classe | Uso na didática | Licença / origem |
|---|---|---|---|
| `br/default/` | `default` | classe padrão (9002, `MusicOnHold(default,30)`) | opsound.org, pacote oficial do Asterisk: veja os arquivos `LICENSE-*` e `CREDITS-*` |
| `br/espera/` | `espera` | música de espera "espera" | Material da Saga |
| `br/callpark/` | `callpark` | chamadas estacionadas (*call park*) | Kevin MacLeod, CC BY 4.0: veja `CREDITOS.txt` |
| `br/outros/` | `outros` | outras músicas (filas, transferências) | Kevin MacLeod, CC BY 4.0: veja `CREDITOS.txt` |
| `es/default/` | `es` | clase predeterminada en español | opsound.org (igual a `br/default`) |
| `es/callpark/` | `es-callpark` | llamadas estacionadas | Material da Saga |
| `es/otros/` | `es-otros` | otras músicas | Kevin MacLeod, CC BY 4.0: veja `CREDITOS.txt` |

As 30 faixas de `br/callpark`, `br/outros` e `es/otros` são diferentes entre si e misturam jazz, instrumental e clássica.
A licença CC BY 4.0 permite redistribuir os arquivos, desde que o crédito seja mantido: não apague os `CREDITOS.txt`.
Fonte: <https://incompetech.com/music/royalty-free/> e <https://creativecommons.org/licenses/by/4.0/>.

As músicas da **bensound.com** não podem ficar neste repositório: os termos da bensound proíbem distribuir os arquivos separados do projeto (§5.1 e §8.1), e a licença grátis não cobre música de espera.
