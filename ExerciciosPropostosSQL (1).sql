use bdprofAlunos;

-- 1. Mostrar todos os alunos. 
SELECT * FROM Aluno; 

-- 2. Mostrar apenas os nomes dos professores. 
SELECT Nome 
FROM professor;

-- 3. Mostrar os departamentos existentes sem repetir valores. 
SELECT DISTINCT departamento 
FROM professor;

-- 4. Mostrar os nomes dos alunos por ordem alfabética.
SELECT Nome 
FROM aluno
ORDER BY Nome ASC;

-- 5. Mostrar os alunos com nota superior a 14. 
SELECT fk_Aluno_idAluno, Nota
FROM leciona
WHERE Nota > 14;

-- 6. Mostrar as notas por ordem decrescente. 
SELECT Nota
FROM leciona
ORDER BY Nota DESC;

-- 7. Mostrar apenas: • aluno • nota da tabela Lecciona.
SELECT fk_Aluno_idAluno AS aluno, Nota
FROM leciona;

-- 8. Mostrar os professores ordenados pelo nome.
SELECT *
FROM professor
ORDER BY Nome ASC;

-- 9. Mostrar alunos cujo nome começa por “T”.

SELECT Nome 
FROM aluno
WHERE nome like "T%";

-- 10. Mostrar alunos com nota entre 14 e 20.

SELECT ALUNO.NOME, LECIONA.NOTA
FROM ALUNO
INNER JOIN LECIONA
ON ALUNO.IDALUNO=LECIONA.FK_ALUNO_IDALUNO
where Nota BETWEEN 14 AND 20;

-- Desafio Final

SELECT ALUNO.NOME, LECIONA.NOTA
FROM ALUNO
INNER JOIN LECIONA
ON ALUNO.IDALUNO=LECIONA.FK_ALUNO_IDALUNO
where Nota >= 10
ORDER BY Nota DESC;