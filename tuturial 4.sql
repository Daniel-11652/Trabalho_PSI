use escola;

-- Update

-- Exemplo 1
UPDATE Alunos
SET idade = 15
WHERE id_aluno = 1;

-- Exemplo 2
UPDATE Alunos
SET turma = '10B'
WHERE id_aluno = 2;

-- Exercício resolvido
-- Atualizar a nota de Matemática da Carla Sousa para 12.
UPDATE Notas
SET nota = 12
WHERE id_aluno = 3
AND disciplina = 'Matemática';

-- Exercícios propostos
-- 1. Atualiza a nota de Inglês do Bruno Costa para 17.
-- 2. Muda a turma da Eva Martins para 10A.
-- 3. Atualiza todas as notas inferiores a 10 para 10.
-- 4. Altera o nome “João Pinto” para “João Pedro Pinto”.
-- 5. Aumenta em 1 valor todas as notas de Ciências.

-- 1
Update notas
set nota = 17
where id_aluno = 2
and disciplina = 'Inglês';

-- 2
UPDATE Alunos
SET turma = '10B'
WHERE id_aluno = 2;

-- 3
update notas
set nota = 10
where nota < 10;

-- 4
Update alunos
set nome = 'João Pedro Pinto'
where id_aluno = 8;

-- 5
UPDATE Notas
SET nota = nota + 1
WHERE disciplina = 'Ciências';

-- Delete

-- Exemplo 1
DELETE FROM Notas
WHERE id_aluno = 8
AND disciplina = 'História';

-- Exemplo 2
DELETE FROM Notas
WHERE nota < 10;

-- Exercício resolvido
DELETE FROM Notas
WHERE id_aluno = 5
AND disciplina = 'Inglês';

-- Exercícios propostos
-- 1. Elimina apenas a nota de Matemática do Bruno Costa.
-- 2. Apaga os registos de alunos da turma 10B.
-- 3. Remove notas iguais a 10.
-- 4. Elimina o aluno com id_aluno = 7.

-- 1
Delete from Notas
where id_aluno = 2
AND disciplina = 'Matemática';

-- 2
Delete from alunos
where turma = '10B';

-- 3
DELETE FROM notas
WHERE nota = 10;

-- 4
Delete from alunos 
where id_aluno = 7;

-- Order By

-- Exemplo 1
SELECT *
FROM Alunos
ORDER BY nome ASC;

-- Exemplo 2
SELECT *
FROM Notas
ORDER BY nota DESC;

-- Exercicio Resolvido
SELECT *
FROM Alunos
ORDER BY idade ASC;

-- Exercícios propostos
-- 1. Ordena as disciplinas alfabeticamente.
-- 2. Mostra os alunos por turma em ordem decrescente.
-- 3. Lista as notas da menor para a maior.
-- 4. Ordena os alunos primeiro pela turma e depois pelo nome.

-- 1
Select *
from notas
Order by disciplina ASC;

-- 2
Select * 
from alunos
Order by turma Desc;

-- 3
Select *
from notas
Order by nota ASC;

-- 4
SELECT *
FROM Alunos
ORDER BY turma DESC, nome ASC;


-- Where

-- Exemplo 1
SELECT *
FROM Alunos
WHERE turma = '9A';

-- Exemplo 2
SELECT *
FROM Notas
WHERE nota > 16;

-- Exercicio Resolvido
SELECT *
FROM Alunos
WHERE idade > 14;

-- Exercicios Propostos
-- 1. Mostrar notas inferiores a 15.
-- 2. Filtrar o aluno chamado “Bruno Costa”.
-- 3. Mostrar disciplinas do aluno com id_aluno = 1.
-- 4. Mostrar apenas alunos das turmas 10A e 10B.
-- 5. Mostrar notas entre 12 e 16.

-- 1
Select nota
From Notas
where nota < 15;

-- 2
Select nome
From alunos
where nome = 'Bruno Costa';

-- 3
Select disciplina
From notas
Where id_aluno = 1;

-- 4
Select *
From alunos
WHERE turma IN ('10A', '10B');

-- 5
Select *
From notas
where nota between 12 and 16;

-- AVG() (Média)

-- Exemplo 1
SELECT AVG(nota) AS media_notas
FROM Notas;

-- Exemplo 2
SELECT AVG(nota) AS media_positivas
FROM Notas
WHERE nota >= 10;

-- Exemplo 3
SELECT AVG(nota) AS media_matematica
FROM Notas
WHERE disciplina = 'Matemática';

-- Exercicio Propostos
-- 1. Calcula a média das notas de Inglês.
-- 2. Calcula a média das notas superiores a 15.
-- 3. Calcula a média das notas do aluno com id_aluno = 1.
-- 4. Calcula a média das notas de Ciências.

-- 1
SELECT AVG(nota) AS media_Ingles
FROM Notas
WHERE disciplina = 'Inglês';

-- 2
SELECT AVG(nota) AS media_superiores_15
FROM Notas
WHERE nota > 15;

-- 3
SELECT AVG(nota) AS media_aluno_1
FROM Notas
WHERE id_aluno = 1;

-- 4
SELECT AVG(nota) AS media_Ciencias
FROM Notas
WHERE disciplina = 'Ciências';


-- COUNT() (Contagem)

-- Exemplo 1
SELECT COUNT(*) AS total_alunos
FROM Alunos;

-- Exemplo 2
SELECT COUNT(*) AS total_notas
FROM Notas;

-- Exercicio Resolvido
SELECT COUNT(*) AS alunos_9A
FROM Alunos
WHERE turma = '9A';

-- Exercicio Propostos
-- 1. Conta os alunos com idade superior a 14.
-- 2. Conta notas superiores a 16.
-- 3. Conta quantos alunos existem por turma.
-- 4. Conta quantas notas existem na disciplina de Matemática.

-- 1
SELECT COUNT(*) AS alunos_idade_superiores_14
FROM Alunos
WHERE idade > 14;

-- 2
SELECT COUNT(*) AS alunos_notas_superiores_16
FROM notas
WHERE nota > 16;

-- 3
SELECT turma, COUNT(*) AS total_alunos_turma
FROM alunos
GROUP BY turma;

-- 4
SELECT COUNT(*) AS total_notas_matematica
FROM notas
WHERE disciplina = 'Matemática';

-- Desafios finais combinados

-- Exercício 1
UPDATE Notas
SET nota = 20
WHERE id_aluno = 1
AND disciplina = 'Inglês';
SELECT *
FROM Notas
ORDER BY nota DESC;

-- Exercicio  2
SELECT COUNT(*) AS notas_positivas
FROM Notas
WHERE nota >= 10;

-- Exercicio 3
SELECT *
FROM Notas
WHERE disciplina = 'Matemática'
AND nota > 12
ORDER BY nota DESC;

-- Exercicio 4
UPDATE Notas
SET nota = nota + 2
WHERE nota < 14;