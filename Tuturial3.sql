CREATE DATABASE ESCOLA;

USE ESCOLA;

-- Criar a tabela
CREATE TABLE Alunos (
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(100),
    idade INT,
    turma VARCHAR(10)
);
use escola;
-- Inserir os dados
INSERT INTO alunos (id_aluno, nome, idade, turma) VALUES
(1, 'Ana Silva', 14, '9A'),
(2, 'Bruno Costa', 15, '9B'),
(3, 'Carla Sousa', 14, '9A'),
(4, 'Diogo Lima', 16, '10A'),
(5, 'Eva Martins', 15, '9C'),
(6, 'Filipe Rocha', 16, '10B'),
(7, 'Inês Melo', 14, '9B'),
(8, 'João Pinto', 15, '10A');

CREATE TABLE Notas (
id_nota INT PRIMARY KEY,
id_aluno INT,
disciplina VARCHAR(100),
nota INT,
FOREIGN KEY (id_aluno) REFERENCES Alunos(id_aluno)
);

-- Inserir os dados
INSERT INTO Notas (id_nota, id_aluno, disciplina, nota) VALUES
(1, 1, 'Matemática', 18),
(2, 1, 'Inglês', 16),
(3, 2, 'Matemática', 12),
(4, 2, 'Inglês', 15),
(5, 3, 'Matemática', 9),
(6, 3, 'Ciências', 14),
(7, 4, 'Matemática', 17),
(8, 5, 'Inglês', 13),
(9, 6, 'Ciências', 19),
(10, 7, 'Matemática', 11),
(11, 8, 'Inglês', 10),
(12, 8, 'História', 16);

SELECT * FROM Alunos;
SELECT * FROM Notas;

-- Para ver nome do aluno + disciplina + nota:
SELECT
Alunos.nome,
Alunos.turma,
Notas.disciplina,
Notas.nota
FROM Alunos
INNER JOIN Notas ON Alunos.id_aluno = Notas.id_aluno;