<?php
//asterisk functions
function getvars_agi() {
	$agivars = array();
	while (!feof(STDIN)) {
		$agivar = trim(fgets(STDIN));
		if ($agivar === '') {
			break;
		}
		else {
			$agivar = explode(':', $agivar);
			$agivars[$agivar[0]] = trim($agivar[1]);
		}
	}
	foreach($agivars as $k=>$v) {
		log_agi("Got $k=$v");
	}
return $agivars;
}

function execute_agi($command) {
	global $debug_mode, $log_file;

	fwrite(STDOUT, "$command\n");
	fflush(STDOUT);
	$result = trim(fgets(STDIN));
	$ret = array('code'=> -1, 'result'=> -1, 'timeout'=> false, 'data'=> '');
	if (preg_match("/^([0-9]{1,3}) (.*)/", $result, $matches)) {
		$ret['code'] = $matches[1];
		$ret['result'] = 0;
		if (preg_match('/^result=([0-9a-zA-Z]*)\s?(?:\(?(.*?)\)?)?$/', $matches[2], $match))  {
			$ret['result'] = $match[1];
			$ret['timeout'] = ($match[2] === 'timeout') ? true : false;
			$ret['data'] = $match[2];
		}
	}
	if ($debug_mode && !empty($logfile)) {
		$fh = fopen($logfile, 'a');
		if ($fh !== false) {
			$res = $ret['result'] . (empty($ret['data']) ? '' : " / $ret[data]");
			fwrite($fh, "-------\n>> $command\n<< $result\n<<     parsed $res\n");
			fclose($fh);
		}
	}
	return $ret;
}

function log_agi($entry, $level = 1) {
	if (!is_numeric($level)) {
		$level = 1;
	}
	$result = execute_agi("VERBOSE \"$entry\" $level");
}

$agivars=getvars_agi();
extract($agivars);
?>
