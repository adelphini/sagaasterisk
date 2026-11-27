#!/usr/bin/php -q
<?php
require '/var/lib/asterisk/agi-bin/phpagi.php';

/* * *
 * Modelo de cobrança: Tempo mínimo/ttm/fração (3/30/6)
 *
 * https://fastway.com.br/fracionamento-de-chamadas-telefonicas.php
 * * */

// $fluxo    = 'ddr';
// $uniqueid = '1532437325.6';
// $billsec  = 7;
$array_parametro = explode(' ',$argv[1]);
$fluxo 	  = $array_parametro[0];
$uniqueid = $array_parametro[1];
$billsec  = $array_parametro[2];

//$fluxo 	  = $argv[1];
//$uniqueid = $argv[2];
//$billsec  = $argv[3];

function calculaCusto($billsec, $valor_minuto)
{
    $tempo_minimo = 3;
    $ttm = 30;
    $fracao = 6;

    if ($billsec <= $tempo_minimo) {
        return 0;
    } elseif ($billsec <= $ttm) {
        return $valor_minuto / 2;
    } elseif ($billsec <= 60) {
        $tempo_restante = $billsec - 30;
        return ($valor_minuto / 2) + (ceil($tempo_restante/6) * ($valor_minuto / 10));
    } else {
        $minutos = floor($billsec / 60);
        $segundos = (($billsec / 60) - $minutos) * 60;

        return ($minutos * $valor_minuto) + (ceil($segundos/6) * ($valor_minuto / 10));
    }
}

try {
	
	$agi=new AGI();
	

	 $conn = new PDO('mysql:host=' . (getenv('SAGA_DB_HOST') ?: 'localhost') . ';dbname=' . (getenv('SAGA_DB_NAME') ?: 'pbxip'), getenv('SAGA_DB_USER') ?: 'asterisk', getenv('SAGA_DB_PASS') ?: 'TROQUE_A_SENHA');

	 $query = "SELECT valor FROM `tab_tarifas` WHERE fluxo = '{$fluxo}'";

	 $stmt = $conn->query($query);
	 $result = $stmt->fetch();
	 
	 $custo = calculaCusto($billsec, $result['valor']);
	 $update = "UPDATE tab_cdr SET custo = ? WHERE uniqueid = ?";

	 //$resultado = $conn->query($update);

	$stmt = $conn->prepare($update);
	$stmt->bindValue(1,$custo);
	$stmt->bindValue(2,$uniqueid);
	
	if(!$stmt->execute()){
		$mensagem = print_r($stmt->errorInfo());
		$agi->set_variable("PERMITIR", $mensagem);	
	}else{
		$agi->set_variable("PERMITIR", 'funcionou');
	}

	 exit;
} catch (PDOException $e) {
	$mensagem = print_r($e->getMessage());
	$agi->set_variable("PERMITIR", $mensagem);
exit;
}

?>