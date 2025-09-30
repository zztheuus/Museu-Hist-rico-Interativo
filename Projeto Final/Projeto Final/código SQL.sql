create database museu2
use museu2

CREATE TABLE Artefato (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    descricao TEXT,
    data_origem VARCHAR(50),
    categoria VARCHAR(50),
    status ENUM('Em Exibição', 'Em Restauração', 'Armazenado')
);

CREATE TABLE Exibicao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100),
    descricao TEXT,
    data_inicio DATE,
    data_termino DATE
);

CREATE TABLE Visitante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    email VARCHAR(100),
    telefone VARCHAR(15),
    lista_interesses TEXT
);

CREATE TABLE EventoEducativo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100),
    data DATE,
    horario TIME,
    descricao TEXT,
    palestrante VARCHAR(100)
);

CREATE TABLE Doacao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome_doador VARCHAR(100),
    data_doacao DATE,
    id_artefato INT,
    FOREIGN KEY (id_artefato) REFERENCES Artefato(id)
);

CREATE TABLE ArtefatoExibicao (
    id_artefato INT,
    id_exibicao INT,
    PRIMARY KEY (id_artefato, id_exibicao),
    FOREIGN KEY (id_artefato) REFERENCES Artefato(id),
    FOREIGN KEY (id_exibicao) REFERENCES Exibicao(id)
);

CREATE TABLE VisitanteEvento (
    id_visitante INT,
    id_evento INT,
    PRIMARY KEY (id_visitante, id_evento),
    FOREIGN KEY (id_visitante) REFERENCES Visitante(id),
    FOREIGN KEY (id_evento) REFERENCES EventoEducativo(id)
);

INSERT INTO Artefato (nome, descricao, data_origem, categoria, status) VALUES
('Pedra de Roseta', 'Artefato essencial para decifrar hieróglifos egípcios', '196 a.C.', 'Arqueologia', 'Em Exibição'),
('Máscara de Tutancâmon', 'Máscara funerária de ouro maciço', '1323 a.C.', 'Arqueologia', 'Em Exibição'),
('David de Michelangelo', 'Escultura em mármore criada por Michelangelo', '1504', 'Escultura', 'Em Exibição'),
('Manuscrito de Voynich', 'Manuscrito medieval enigmático', 'Século XV', 'Manuscritos', 'Em Exibição'),
('Armadura de Henrique VIII', 'Armadura de combate de Henrique VIII, usada em batalhas no século XVI', '1520', 'Arqueologia', 'Em Exibição');

INSERT INTO Exibicao (titulo, descricao, data_inicio, data_termino) VALUES
('Pedra de Roseta', 'Exposição sobre a Pedra de Roseta', '1799-07-15', NULL),
('Máscara de Tutancâmon', 'Exposição sobre a lendária Máscara de Tutancâmon', '1922-11-04', NULL),
('David de Michelangelo', 'Exposição dedicada à escultura renascentista', '1873-05-22', NULL),
('Manuscrito de Voynich', 'Exposição sobre o enigmático Manuscrito de Voynich', '2000-05-15', NULL),
('Armadura de Henrique VIII', 'Exposição sobre a armadura de Henrique VIII', '2005-03-15', NULL);

INSERT INTO ArtefatoExibicao (id_artefato, id_exibicao) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

INSERT INTO Visitante (nome, email, telefone, lista_interesses) VALUES
('João Silva', 'joao.silva@email.com', '1234-5678', 'História Antiga, Arqueologia'),
('Maria Oliveira', 'maria.oliveira@email.com', '9876-5432', 'Arte Moderna, Escultura'),
('Carlos Souza', 'carlos.souza@email.com', '5555-3333', 'Manuscritos, História Medieval');

INSERT INTO EventoEducativo (titulo, data, horario, descricao, palestrante) VALUES
('Oficina de Escultura', '2024-12-10', '14:00:00', 'Oficina para aprender a esculpir em mármore', 'Roberto Martins'),
('Palestra sobre Egito Antigo', '2024-12-15', '10:00:00', 'Palestra sobre a civilização egípcia antiga e seus artefatos', 'Ana Costa');

INSERT INTO VisitanteEvento (id_visitante, id_evento) VALUES
(1, 2), (2, 1), (3, 2);

INSERT INTO Doacao (nome_doador, data_doacao, id_artefato) VALUES
('Eduardo Lima', '2024-11-20', 3), -- Doação de "David de Michelangelo"
('Fernanda Costa', '2024-11-22', 5); -- Doação de "Armadura de Henrique VIII"