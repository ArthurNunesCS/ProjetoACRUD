INSERT INTO tbl_PaisesSede (nome_Pais)
VALUES('Canadá'),('Estados Unidos'),('México');

INSERT INTO tbl_Cidades (nome_Cidade, id_PaisSede) VALUES
-- Canadá
('Toronto', 1),
('Vancouver', 1),

-- Estados Unidos
('Atlanta', 2),
('Boston', 2),
('Dallas', 2),
('Houston', 2),
('Kansas City', 2),
('Los Angeles', 2),
('Miami', 2),
('New York / New Jersey', 2),
('Philadelphia', 2),
('San Francisco Bay Area', 2),
('Seattle', 2),

-- México
('Guadalajara', 3),
('Cidade do México', 3),
('Monterrey', 3);

INSERT INTO tbl_Estadios (nome_estadio, id_Cidade) VALUES
-- Canadá
('BMO Field', 1),
('BC Place', 2),

-- Estados Unidos
('Mercedes-Benz Stadium', 3),
('Gillette Stadium', 4),
('AT&T Stadium', 5),
('NRG Stadium', 6),
('Arrowhead Stadium', 7),
('SoFi Stadium', 8),
('Hard Rock Stadium', 9),
('MetLife Stadium', 10),
('Lincoln Financial Field', 11),
('Levi''s Stadium', 12),
('Lumen Field', 13),

-- México
('Estadio Akron', 14),
('Estadio Azteca', 15),
('Estadio BBVA', 16);


INSERT INTO tbl_Continente (nome_Continente) VALUES
('África'),
('América do Norte'),
('América do Sul'),
('Ásia'),
('Europa'),
('Oceania');

INSERT INTO tbl_Grupos (nome_grupo) VALUES
('A'),
('B'),
('C'),
('D'),
('E'),
('F'),
('G'),
('H'),
('I'),
('J'),
('K'),
('L');

INSERT INTO tbl_Selecoes
(nome_pais, img_bandeira, id_Continente, id_grupo)
VALUES

-- Grupo A
('México', 'mexico.png', 2, 1),
('África do Sul', 'africa_do_sul.png', 1, 1),
('Coreia do Sul', 'coreia_do_sul.png', 4, 1),
('República Tcheca', 'republica_tcheca.png', 5, 1),

-- Grupo B
('Canadá', 'canada.png', 2, 2),
('Bósnia e Herzegovina', 'bosnia.png', 5, 2),
('Catar', 'catar.png', 4, 2),
('Suíça', 'suica.png', 5, 2),

-- Grupo C
('Brasil', 'brasil.png', 3, 3),
('Marrocos', 'marrocos.png', 1, 3),
('Haiti', 'haiti.png', 2, 3),
('Escócia', 'escocia.png', 5, 3),

-- Grupo D
('Estados Unidos', 'estados_unidos.png', 2, 4),
('Austrália', 'australia.png', 6, 4),
('Paraguai', 'paraguai.png', 3, 4),
('Turquia', 'turquia.png', 4, 4),

-- Grupo E
('Alemanha', 'alemanha.png', 5, 5),
('Equador', 'equador.png', 3, 5),
('Costa do Marfim', 'costa_do_marfim.png', 1, 5),
('Curaçao', 'curacao.png', 2, 5),

-- Grupo F
('Países Baixos', 'paises_baixos.png', 5, 6),
('Japão', 'japao.png', 4, 6),
('Tunísia', 'tunisia.png', 1, 6),
('Suécia', 'suecia.png', 5, 6),

-- Grupo G
('Bélgica', 'belgica.png', 5, 7),
('Egito', 'egito.png', 1, 7),
('Irã', 'ira.png', 4, 7),
('Nova Zelândia', 'nova_zelandia.png', 6, 7),

-- Grupo H
('Espanha', 'espanha.png', 5, 8),
('Cabo Verde', 'cabo_verde.png', 1, 8),
('Arábia Saudita', 'arabia_saudita.png', 4, 8),
('Uruguai', 'uruguai.png', 3, 8),

-- Grupo I
('França', 'franca.png', 5, 9),
('Senegal', 'senegal.png', 1, 9),
('Emirados Árabes Unidos', 'emirados_arabes_unidos.png', 4, 9),
('Noruega', 'noruega.png', 5, 9),

-- Grupo J
('Argentina', 'argentina.png', 3, 10),
('Argélia', 'argelia.png', 1, 10),
('Áustria', 'austria.png', 5, 10),
('Jordânia', 'jordania.png', 4, 10),

-- Grupo K
('Portugal', 'portugal.png', 5, 11),
('República Democrática do Congo', 'congo.png', 1, 11),
('Uzbequistão', 'uzbequistao.png', 4, 11),
('Colômbia', 'colombia.png', 3, 11),

-- Grupo L
('Inglaterra', 'inglaterra.png', 5, 12),
('Croácia', 'croacia.png', 5, 12),
('Gana', 'gana.png', 1, 12),
('Panamá', 'panama.png', 2, 12);


INSERT INTO tbl_Fases (descricao) VALUES
('Fase de Grupos'),
('16 Avos de Final'),
('Oitavas de Final'),
('Quartas de Final'),
('Semifinal'),
('Disputa de 3º Lugar'),
('Final');

INSERT INTO tbl_Jogos
(id_fase,id_Estadio,data_Jogo,hora_Jogo,id_Time1,id_Time2,gols_Time1,gols_Time2,Status_Jogo)
VALUES

-- Grupo A: México 2 x 0 África do Sul (No Estádio Azteca - id_Estadio: 15)
(1, 15, '2026-06-11', '16:00:00', 1, 2, 2, 0, 'Encerrado'),

-- Grupo A: Coreia do Sul 2 x 1 República Tcheca (No Estádio Akron - id_Estadio: 14)
(1, 14, '2026-06-11', '23:00:00', 3, 4, 2, 1, 'Encerrado'),

-- Grupo B: Canadá 1 x 1 Bósnia e Herzegovina (No BC Place - id_Estadio: 2)
(1, 2, '2026-06-12', '16:00:00', 5, 6, 1, 1, 'Encerrado'),

-- Grupo D: Estados Unidos 4 x 1 Paraguai (No Mercedes-Benz Stadium - id_Estadio: 3)
(1, 3, '2026-06-12', '22:00:00', 13, 15, 4, 1, 'Encerrado'),

-- Grupo B: Catar 1 x 1 Suíça (San Francisco Bay Area - id_Estadio: 12) - 16:00h Brasília
(1, 12, '2026-06-13', '16:00:00', 7, 8, 1, 1, 'Encerrado'),

-- Grupo C: Brasil 1 x 1 Marrocos (New York / New Jersey - id_Estadio: 10) - 19:00h Brasília
(1, 10, '2026-06-13', '19:00:00', 9, 10, 1, 1, 'Encerrado'),

-- Grupo C: Haiti 0 x 1 Escócia (Boston - id_Estadio: 4) - 22:00h Brasília
(1, 4, '2026-06-13', '22:00:00', 11, 12, 0, 1, 'Encerrado'),

-- Grupo D: Austrália 2 x 0 Turquia (Vancouver - id_Estadio: 2) - 01:00h Brasília (madrugada de Sáb p/ Dom)
(1, 2, '2026-06-14', '01:00:00', 14, 16, 2, 0, 'Encerrado'),

-- Grupo E: Alemanha 7 x 1 Curaçao (Houston - id_Estadio: 6) - 14:00h Brasília
(1, 6, '2026-06-14', '14:00:00', 17, 20, 7, 1, 'Encerrado'),

-- Grupo F: Países Baixos 2 x 2 Japão (Dallas - id_Estadio: 5) - 17:00h Brasília
(1, 5, '2026-06-14', '17:00:00', 21, 22, 2, 2, 'Encerrado'),

-- Grupo E: Costa do Marfim 1 x 0 Equador (Philadelphia - id_Estadio: 11) - 20:00h Brasília
(1, 11, '2026-06-14', '20:00:00', 19, 18, 1, 0, 'Encerrado'),

-- Grupo F: Suécia 5 x 1 Tunísia (Monterrey - id_Estadio: 16) - 23:00h Brasília
(1, 16, '2026-06-14', '23:00:00', 24, 23, 5, 1, 'Encerrado'),

-- Grupo H: Espanha 0 x 0 Cabo Verde (Atlanta - id_Estadio: 3) - 13:00h Brasília
(1, 3, '2026-06-15', '13:00:00', 29, 30, 0, 0, 'Encerrado'),

-- Grupo G: Bélgica 1 x 1 Egito (Seattle - id_Estadio: 13) - 16:00h Brasília
(1, 13, '2026-06-15', '16:00:00', 25, 26, 1, 1, 'Encerrado'),

-- Grupo H: Arábia Saudita 1 x 1 Uruguai (Miami - id_Estadio: 9) - 19:00h Brasília
(1, 9, '2026-06-15', '19:00:00', 31, 32, 1, 1, 'Encerrado'),

-- Grupo G: Irã 2 x 2 Nova Zelândia (Los Angeles - id_Estadio: 8) - 22:00h Brasília
(1, 8, '2026-06-15', '22:00:00', 27, 28, 2, 2, 'Encerrado'),

-- Grupo I: França 3 x 1 Senegal (New York / New Jersey - id_Estadio: 10) - 16:00h Brasília
(1, 10, '2026-06-16', '16:00:00', 33, 34, 3, 1, 'Encerrado'),

-- Grupo I: Noruega 4 x 1 Jordânia (Boston - id_Estadio: 4) - 19:00h Brasília
(1, 4, '2026-06-16', '19:00:00', 36, 40, 4, 1, 'Encerrado'),  -- VER ESTE

-- Grupo J: Argentina 3 x 0 Argélia (Kansas City - id_Estadio: 7) - 22:00h Brasília
(1, 7, '2026-06-16', '22:00:00', 37, 38, 3, 0, 'Encerrado'),

-- Grupo L: Gana 1 x 0 Panamá (Toronto - id_Estadio: 1) - 13:00h Brasília
(1, 1, '2026-06-17', '13:00:00', 47, 48, 1, 0, 'Encerrado'),

-- Grupo L: Inglaterra 4 x 2 Croácia (Dallas - id_Estadio: 5) - 16:00h Brasília
(1, 5, '2026-06-17', '16:00:00', 45, 46, 4, 2, 'Encerrado'),

-- Grupo K: Portugal 1 x 1 República Democrática do Congo (Houston - id_Estadio: 6) - 19:00h Brasília
(1, 6, '2026-06-17', '19:00:00', 41, 42, 1, 1, 'Encerrado'),

-- Grupo K: Uzbequistão 1 x 3 Colômbia (Cidade do México - id_Estadio: 15) - 22:00h Brasília
(1, 15, '2026-06-17', '22:00:00', 43, 44, 1, 3, 'Encerrado'),

-- Grupo B: Bósnia e Herzegovina 1 x 2 Suíça (Atlanta - id_Estadio: 3) - 16:00h Brasília
(1, 3, '2026-06-18', '16:00:00', 6, 8, 1, 4, 'Encerrado'),

-- Grupo A: África do Sul 1 x 1 República Tcheca (San Francisco - id_Estadio: 12) - 19:00h Brasília
(1, 12, '2026-06-18', '19:00:00', 2, 4, 1, 1, 'Encerrado'),

-- Grupo A: México 2 x 1 Coreia do Sul (Seattle - id_Estadio: 13) - 22:00h Brasília
(1, 13, '2026-06-18', '22:00:00', 1, 3, 1, 0, 'Encerrado'),


-- Grupo D: Estados Unidos 2 x 0 Austrália (Seattle - id_Estadio: 13) - 16:00h Brasília
(1, 13, '2026-06-19', '16:00:00', 13, 14, 2, 0, 'Encerrado'),

-- Grupo C: Escócia 0 x 1 Marrocos (Miami - id_Estadio: 9) - 19:00h Brasília
(1, 9, '2026-06-19', '19:00:00', 12, 10, 0, 1, 'Encerrado'),

-- Grupo C: Brasil 3 x 0 Haiti (Guadalajara - id_Estadio: 14) - 22:00h Brasília
(1, 14, '2026-06-19', '22:00:00', 9, 11, 3, 0, 'Encerrado'),

-- Grupo D: Turquia 0 x 1 Paraguai (New York / New Jersey - id_Estadio: 10) - 13:00h Brasília
(1, 10, '2026-06-20', '13:00:00', 16, 15, 0, 1, 'Encerrado'),

-- Grupo F: Países Baixos 5 x 1 Suécia (San Francisco - id_Estadio: 12) - 16:00h Brasília
(1, 12, '2026-06-20', '16:00:00', 21, 24, 5, 1, 'Encerrado'),

-- Grupo E: Alemanha 2 x 1 Costa do Marfim (Los Angeles - id_Estadio: 8) - 19:00h Brasília
(1, 8, '2026-06-20', '19:00:00', 17, 19, 2, 1, 'Encerrado'),

-- Grupo E: Equador 0 x 0 Curaçao (Boston - id_Estadio: 4) - 22:00h Brasília
(1, 4, '2026-06-20', '22:00:00', 18, 20, 0, 0, 'Encerrado'),

-- Grupo F: Tunísia 0 x 4 Japão (Kansas City - id_Estadio: 7) - 01:00h Brasília
(1, 7, '2026-06-21', '01:00:00', 23, 22, 0, 4, 'Encerrado'),

-- Grupo H: Espanha 4 x 0 Arábia Saudita (Cidade do México - id_Estadio: 15) - 13:00h Brasília
(1, 15, '2026-06-21', '13:00:00', 29, 31, 4, 0, 'Encerrado'),

-- Grupo G: Bélgica 0 x 0 Irã (Houston - id_Estadio: 6) - 16:00h Brasília
(1, 6, '2026-06-21', '16:00:00', 25, 27, 0, 0, 'Encerrado'),

-- Jogo salvo como 'Jogando' com o placar parcial do momento (27')
(1, 5, '2026-06-21', '19:00:00', 32, 30, 2, 2, 'Encerrado');



INSERT INTO tbl_Jogos 
(id_fase, id_Estadio, data_Jogo, hora_Jogo, id_Time1, id_Time2, gols_Time1, gols_Time2, Status_Jogo) 
VALUES
-- Grupo G: Egito 1 x 2 Nova Zelândia (id_Estadio: 2) - 22:00h Brasília
(1, 2, '2026-06-21', '22:00:00', 26, 28, 0, 1, 'Encerrado');























