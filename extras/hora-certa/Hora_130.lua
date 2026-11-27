--[[
  Hora Certa (130) em Lua - Saga Asterisk SCF(TM) InCompany
  Mesma lógica do Hora_130.txt (extensions.conf), escrita para o pbx_lua.

  Onde fica: /etc/asterisk/extensions.lua
  Áudios usados: /var/lib/asterisk/sounds/pt_BR/hours/ (ou pt_PT, es, en: o mesmo script toca no idioma do ramal)
    HH.gsm   -> "são HH horas"      (ex.: 14)
    HHf.gsm  -> "são HH horas" exato (minuto 00)
    MMm.gsm  -> "e MM minutos"      (ex.: 05m)

  Pré-requisitos:
    1) Módulo carregado:  asterisk -rx "module show like pbx_lua"
       Se não aparecer: apt install liblua5.4-dev, rode ./configure de novo,
       habilite pbx_lua em "PBX Modules" no menuselect, make && make install.
    2) O ramal que liga precisa de language=pt_BR (como no Livro da Saga).

  Recarregar após editar:  asterisk -rx "module reload pbx_lua.so"
  Testar no CLI:           dialplan show 1002@hora-certa
--]]

extensions = extensions or {}

local function hora_certa(context, extension)
  app.verbose(1, "Hora Certa via Lua")
  app.answer()
  app.wait(0.1)

  -- Hora e minuto do servidor (mesmo relógio que ${EPOCH} no dialplan)
  local hora = os.date("%H")
  local min  = os.date("%M")

  if min == "00" then
    app.playback("hours/" .. hora .. "f")
  else
    app.playback("hours/" .. hora)
    app.wait(0.1)
    app.playback("hours/" .. min .. "m")
  end

  app.hangup()
end

extensions["hora-certa"] = {
  ["1002"] = hora_certa,
}

--[[
  Para usar a partir dos ramais, inclua o contexto Lua no extensions.conf:

    [internal]
    include => hora-certa

  Atenção: 1002 é o número do exemplo original de sala. No dialplan do
  Livro da Saga os ramais vão de 6001 a 6002 e não há conflito; se a sua
  turma usar ramais 1XXX, troque "1002" por outro número (ex.: "130").
--]]
