#!/usr/bin/php -q
<?php
$consulta = false;
require_once('/var/lib/asterisk/agi-bin/lg-agi_funcs.php');

log_agi("#############################");
log_agi("#### LG: Modulo de Horas ####");
log_agi("#############################");

date_default_timezone_set("America/Sao_Paulo");
$horas = (int) date("G");
$min = date("i");
$minutos = (int) $min;
log_agi("Horas: ".$horas.":".$min);
if (($horas==1) || ($horas==2)) {
	execute_agi("EXEC PLAYBACK hours/".$horas."f");
	} else {
	execute_agi("EXEC PLAYBACK hours/".$horas);
	}
execute_agi("EXEC PLAYBACK hours/".$minutos."m");

log_agi("#############################");

execute_agi("HANGUP");
?>
