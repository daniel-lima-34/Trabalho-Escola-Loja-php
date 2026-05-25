<?php
// Configurações de conexão fornecidas pelo InfinityFree
$host    = "sql311.infinityfree.com"; 
$usuario = "if0_42011075";
$senha   = "18122009Daniel";

$banco   = "if0_42011075_XXX"; 

try {
    $conexao = new PDO("mysql:host=$host;dbname=$banco;charset=utf8", $usuario, $senha);
    
    $conexao->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $conexao->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

} catch (PDOException $e) {
    die("Erro crítico de conexão com o banco de dados da 人類社: " . $e->getMessage());
}
