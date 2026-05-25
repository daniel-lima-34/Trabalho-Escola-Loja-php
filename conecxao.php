<?php
$host    = "sql311.infinityfree.com"; 

$usuario = "if0_42011075";

$senha   = "18122009Daniel";

$banco   = "if0_42011075_XXX"; 

$conexao = mysqli_connect($host, $usuario, $senha, $banco);

if (!$conexao) {
    die("Erro na conexão: " . mysqli_connect_error());
}

echo "Conectado com sucesso ao banco da 人類社!";
?>