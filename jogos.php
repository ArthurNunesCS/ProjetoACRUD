<?php
    include ("conexao.php"); // Carregando o arquivo conexao.php
    $jogos = []; // Criando um vetor vazio

    if($_SERVER["REQUEST_METHOD"] == "POST" && !empty($_POST["data_jogo"])) {
        $dataSelecionada = $_POST["data_jogo"]

        $sql = "
    select 
        tbl_jogos.id_jogo,
        tbl_jogos.data_jogo,
        tbl_jogos.hora_jogo,
        tbl_jogos.gols_time1,
        tbl_jogos.gols_time2,
        time1.nome_pais as nometime1,
        time2.nome_pais as nometime2,
        time1.img_bandeira as bandeira1,
        time2.img_bandeira as bandeira2,
        tbl_estadios.nome_estadio as nome_estadio
        
    from tbl_jogos 
    inner join tbl_selecoes as time1
        on tbl_jogos.id_Time1 = time1.id_pais
        
    inner join tbl_selecoes as time2
        on tbl_jogos.id_Time2 = time2.id_pais
        
    inner join tbl_estadios 
        on tbl_jogos.id_Estadio = tbl_estadios.id_Estadio

    where tbl_jogos.data_Jogo = '2026-06-11'
    order by tbl_jogos.hora_Jogo asc;";
    }
?>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Jogos do Dia</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="container">

    <h1>Consultar Jogos por Data</h1>

    <!-- FORMULÁRIO -->
    <div class="form-box">
        <form method="POST" action="jogos.php">
            <label>Selecione a data:</label><br><br>
            <input type="date" name="data_jogo" required>
            <button type="submit">Buscar Jogos</button>
        </form>
    </div>

    <!-- RESULTADOS (Exemplo de exibição estática para fins de design) -->
    <div class="jogo">

        <h2>21/06/2026 - 16:00</h2>

        <div class="times">

            <!-- TIME 1 -->
            <div class="time">
                <img src="img/espanha.png" class="bandeira">
                <span class="nome-time">Espanha</span>
            </div>

            <!-- PLACAR -->
            <div class="placar">
                0 x 0
            </div>

            <!-- TIME 2 -->
            <div class="time">
                <img src="img/arabia_saudita.png" class="bandeira">
                <span class="nome-time">Arábia Saudita</span>
            </div>

        </div>

        <div class="estadio">
            Estádio: Estadio Azteca
        </div>

    </div>

</div>

</body>
</html>