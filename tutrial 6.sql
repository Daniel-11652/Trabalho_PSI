-- O que é um JOIN?

-- Estrutura geral
SELECT campos
FROM tabela1
JOIN tabela2
ON tabela1.coluna = tabela2.coluna;

-- INNER JOIN

-- Exemplo
SELECT CLIENTES.nome, ENCOMENDAS.valor
FROM CLIENTES
INNER JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercício Resolvido
SELECT CLIENTES.cidade, ENCOMENDAS.valor
FROM CLIENTES
INNER JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercícios Propostos
-- 1. Mostrar nome do cliente e id da encomenda.
-- 2. Mostrar todos os clientes com encomendas.
-- 3. Mostrar cidade dos clientes com encomendas.

-- 1
SELECT CLIENTES.nome, ENCOMENDAS.id_encomenda
FROM CLIENTES
INNER JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- 2
SELECT DISTINCT CLIENTES.nome
FROM CLIENTES
INNER JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- 3
SELECT CLIENTES.*
FROM CLIENTES
INNER JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- LEFT JOIN
-- Exemplo
SELECT CLIENTES.nome, ENCOMENDAS.valor
FROM CLIENTES
LEFT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercicio Resolvido
SELECT CLIENTES.nome, ENCOMENDAS.id_encomenda
FROM CLIENTES
LEFT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercicios Propostos
-- 1. Mostrar todos os clientes usando LEFT JOIN.
-- 2. Mostrar clientes sem encomendas.

--  1
SELECT DISTINCT CLIENTES.*
FROM CLIENTES
LEFT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- 2 Mostrar clientes sem encomendas
Select Clientes.nome, Count(Encomendas.id_encomenda) as nEncomendas
from clientes
left join encomendas
on clientes.id_cliente=encomendas.id_cliente
group by clientes.nome
having Count(Encomendas.id_encomenda)=0;



-- RIGHT JOIN
-- Exemplo
SELECT CLIENTES.nome, ENCOMENDAS.valor
FROM CLIENTES
RIGHT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercício Resolvido
SELECT CLIENTES.nome, ENCOMENDAS.id_encomenda
FROM CLIENTES
RIGHT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Exercicios Propostos
-- 1. Fazer um RIGHT JOIN entre CLIENTES e ENCOMENDAS.
-- 2. Mostrar todos os ids de encomendas.

-- 1
SELECT CLIENTES.*, ENCOMENDAS.*
FROM CLIENTES
RIGHT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- 2
SELECT DISTINCT ENCOMENDAS.id_encomenda
FROM CLIENTES
RIGHT JOIN ENCOMENDAS
ON CLIENTES.id_cliente = ENCOMENDAS.id_cliente;

-- Subpesquisas
-- Exemplo
SELECT nome
FROM CLIENTES
WHERE id_cliente IN (
SELECT id_cliente
FROM ENCOMENDAS);

-- Exemplo com Média
SELECT *
FROM ENCOMENDAS
WHERE valor > (
SELECT AVG(valor)
FROM ENCOMENDAS);

-- Exercício Resolvido
SELECT nome
FROM CLIENTES
WHERE id_cliente NOT IN (
SELECT id_cliente
FROM ENCOMENDAS);	

-- Exercícios Propostos
-- 1. Mostrar encomendas inferiores à média.
-- 2. Mostrar clientes com encomendas superiores a 200.
-- 3. Mostrar clientes que tenham encomendas.

-- 1
SELECT *
FROM ENCOMENDAS
WHERE valor < (
SELECT AVG(valor)
FROM ENCOMENDAS);

-- 2
SELECT nome
FROM CLIENTES
WHERE id_cliente IN (
    SELECT id_cliente
    FROM ENCOMENDAS
    WHERE valor > 200
);

-- 3
SELECT nome
FROM CLIENTES
WHERE id_cliente IN (
SELECT id_cliente
FROM ENCOMENDAS);

-- Operador IN
-- Exemplo
SELECT nome
FROM CLIENTES
WHERE id_cliente IN (1,2);

-- Exercício Resolvido
SELECT nome
FROM CLIENTES
WHERE cidade IN ('Braga','Porto');

-- Exercícios Propostos
-- 1. Mostrar clientes de Lisboa.
-- 2. Mostrar clientes com id 1 e 3.

-- 1
SELECT nome
FROM CLIENTES
WHERE cidade IN ('Lisboa');

-- 2
SELECT nome
FROM CLIENTES
WHERE id_cliente IN (1,3);

-- UNION
-- Exemplo
-- Tabela FORNECEDORES
-- nome
-- Carlos
-- Rita

-- Consulta UNION
-- Exemplo
SELECT nome
FROM CLIENTES
UNION
SELECT nome
FROM FORNECEDORES;

-- Exercício Resolvido
SELECT cidade
FROM CLIENTES
UNION
SELECT cidade
FROM FORNECEDORES;

-- Exercícios Propostos
-- 1. Fazer união de nomes.
-- 2. Fazer união de cidades.

-- 1
SELECT nome
FROM CLIENTES
UNION
SELECT nome
FROM FORNECEDORES;

-- 2
SELECT cidade
FROM CLIENTES
UNION
SELECT cidade
FROM FORNECEDORES;

-- UNION ALL
-- Exemplo
SELECT nome
FROM CLIENTES
UNION ALL
SELECT nome
FROM FORNECEDORES;

-- Exercício Resolvido
SELECT cidade
FROM CLIENTES
UNION ALL
SELECT cidade
FROM FORNECEDORES;

-- Exercícios Propostos
-- 1. Fazer UNION ALL de nomes.
-- 2. Fazer UNION ALL de cidades.

-- 1 
SELECT nome
FROM CLIENTES
UNION ALL
SELECT nome
FROM FORNECEDORES;

-- 2
SELECT cidade
FROM CLIENTES
UNION ALL
SELECT cidade
FROM FORNECEDORES;
