create database if not exists db_Mundial2026
	character set utf8mb4
    collate utf8mb4_general_ci;
use db_Mundial2026;

create table if not exists tbl_PaisesSede(
	id_PaisSede int auto_increment primary key,
    nome_Pais varchar(25) not null
);

create table if not exists tbl_Cidades(
	id_Cidade int auto_increment primary key,
    nome_Cidade varchar(100) not null,
    id_PaisSede int not null,
    constraint fk_PaisesSede_Cidades
		foreign key (id_PaisSede)
        references tbl_PaisesSede(id_PaisSede)
);

create table if not exists tbl_Fases(
	id_Fase int auto_increment primary key,
    descricao varchar(15) not null
);

create table if not exists tbl_Grupos(
	id_Grupo int auto_increment primary key,
    nome_Grupo char(1) not null
);

create table if not exists tbl_Continente(
	id_Continente int auto_increment primary key,
    nome_Continente varchar(10) not null
);

create table if not exists tbl_Selecoes(
	id_Selecao int auto_increment primary key,
    nome_Selecao varchar(30) not null,
    sigla char(3) not null,
    img_Bandeira varchar(30) not null,
    id_Continente int not null,
    id_Grupo int not null,
	constraint fk_Continente_Selecoes
		foreign key (id_Continente)
        references tbl_Continente(id_Continente),
	constraint fk_Grupo_Selecoes
		foreign key (id_Grupo)
        references tbl_Grupos(id_Grupo)
);

create table if not exists tbl_Estadios(
	id_Estadio int auto_increment primary key,
    nome_Estadio varchar(32) not null,
    id_Cidade int not null,
    constraint fk_Cidade_Estadios
		foreign key (id_Cidade)
        references tbl_Cidades(id_Cidade)
);

create table if not exists tbl_Jogos(
	id_Jogo int auto_increment primary key,
    id_Fase int not null,
    id_Estadio int not null,
    data_hora datetime not null,
    id_Time1 int not null,
    id_Time2 int not null,
    gols_Time1 tinyint default 0 not null,
    gols_Time2 tinyint default 0 not null,
    constraint fk_Fase_Jogos
		foreign key (id_Fase)
        references tbl_Fases(id_Fase),
	constraint fk_Estadio_Jogos
		foreign key (id_Estadio)
        references tbl_Estadios(id_Estadio),
	constraint fk_Selecoes_Jogos1
		foreign key (id_Time1)
        references tbl_Selecoes(id_Selecao),
	constraint fk_Selecoes_Jogos2
		foreign key (id_Time2)
        references tbl_Selecoes(id_Selecao)
);