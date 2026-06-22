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