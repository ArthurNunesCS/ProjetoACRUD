create database if not exists db_copa2026
	character set utf8mb4
    collate utf8mb4_general_ci;
use db_copa2026;
CREATE TABLE tbl_PaisesSede (
    id_PaisSede INT AUTO_INCREMENT PRIMARY KEY,
    nome_Pais VARCHAR(50) NOT NULL
);

CREATE TABLE tbl_Cidades (
    id_Cidade INT AUTO_INCREMENT PRIMARY KEY,
    nome_Cidade VARCHAR(100) NOT NULL,
    id_PaisSede INT NOT NULL,
    CONSTRAINT fk_Cidade_PaisSede FOREIGN KEY (id_PaisSede) REFERENCES tbl_PaisesSede(id_PaisSede)
);

CREATE TABLE tbl_Estadios (
    id_Estadio INT AUTO_INCREMENT PRIMARY KEY,
    nome_estadio VARCHAR(100) NOT NULL,
    id_Cidade INT NOT NULL,
    CONSTRAINT fk_Estadio_Cidade FOREIGN KEY (id_Cidade) REFERENCES tbl_Cidades(id_Cidade)
);

CREATE TABLE tbl_Continente (
    id_Continente INT AUTO_INCREMENT PRIMARY KEY,
    nome_Continente VARCHAR(50) NOT NULL
);

CREATE TABLE tbl_Grupos (
    id_grupo INT AUTO_INCREMENT PRIMARY KEY,
    nome_grupo CHAR(1) NOT NULL
);

CREATE TABLE tbl_Selecoes (
    id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nome_pais VARCHAR(100) NOT NULL,
    img_bandeira VARCHAR(255),
    id_Continente INT NOT NULL,
    id_grupo INT NOT NULL,
    CONSTRAINT fk_Selecao_Continente FOREIGN KEY (id_Continente) REFERENCES tbl_Continente(id_Continente),
    CONSTRAINT fk_Selecao_Grupo FOREIGN KEY (id_grupo) REFERENCES tbl_Grupos(id_grupo)
);

CREATE TABLE tbl_Fases (
    id_fase INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL
);


CREATE TABLE tbl_Jogos (
    id_jogo INT AUTO_INCREMENT PRIMARY KEY,
    id_fase INT NOT NULL,
    id_Estadio INT NOT NULL,
    data_Jogo DATE NOT NULL,
    hora_Jogo TIME NOT NULL,
    id_Time1 INT NOT NULL,
    id_Time2 INT NOT NULL,
    gols_Time1 INT DEFAULT 0,
    gols_Time2 INT DEFAULT 0,
    Status_Jogo ENUM('Agendado','Jogando','Encerrado') DEFAULT 'Agendado',
    CONSTRAINT fk_Jogo_Fase FOREIGN KEY (id_fase) REFERENCES tbl_Fases(id_fase),
    CONSTRAINT fk_Jogo_Estadio FOREIGN KEY (id_Estadio) REFERENCES tbl_Estadios(id_Estadio),
    CONSTRAINT fk_Jogo_Time1 FOREIGN KEY (id_Time1) REFERENCES tbl_Selecoes(id_pais),
    CONSTRAINT fk_Jogo_Time2 FOREIGN KEY (id_Time2) REFERENCES tbl_Selecoes(id_pais)
);
