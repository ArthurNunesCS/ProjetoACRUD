<?php
    $servidor = "localhost"; // Secebe o servidor; nesse caso, estamos salvando local, então localhost
    $usuario = "root"; // Usuário padrão
    $senha = "12345678"; // Senha para acessar o banco
    $banco = "db_copa2026"; // Nome do banco

    try {
        $cn = new PDO("mysql:host=$servidor;dbname=$banco;charset=utf8",$usuario,$senha);
        //echo "Conexão realizada com sucesso!";
    }
    catch(PDOExcpetion $erro)
    {
        echo"Erro ao conectar: " . $erro->getMessage(); // getMessage é um método que pegará a mensagem de erro
    }
?>