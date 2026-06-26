use fixolas;

-- Exercício Resolvido
SELECT DISTINCT cidade
FROM CLIENTES;

-- Exercicios Propostos 
-- 1. Mostrar nomes distintos dos clientes.
-- 2. Mostrar valores distintos das encomendas.
-- 3. Mostrar cidades diferentes existentes na tabela CLIENTES.

-- 1
Select Distinct nome
From clientes;

-- 2
Select Distinct valor
From encomendas;

-- 3
Select Distinct cidade 
From clientes;

-- Predicado ALL

-- Exercício Resolvido
SELECT valor
FROM ENCOMENDAS
WHERE valor > ALL (
SELECT valor
FROM ENCOMENDAS
WHERE id_cliente = 4);

-- Exercicios Propostos
-- 1. Mostrar encomendas maiores que todas as encomendas do cliente 2.
-- 2. Mostrar encomendas menores que todas as encomendas do cliente 1. 

-- 1
SELECT valor
FROM ENCOMENDAS
WHERE valor > ALL (
SELECT valor
FROM ENCOMENDAS
WHERE id_cliente = 2);

-- 2
SELECT valor
FROM ENCOMENDAS
WHERE valor > ALL (
SELECT valor
FROM ENCOMENDAS
WHERE id_cliente = 1);

-- COUNT()
-- Contar clientes
-- SELECT COUNT(*) AS total_clientes
-- FROM CLIENTES;

-- SUM()
-- Somar valores das encomendas
-- SELECT SUM(valor) AS total_vendas
-- FROM ENCOMENDAS;

-- AVG()
-- Média das encomendas
-- SELECT AVG(valor) AS media
-- FROM ENCOMENDAS;

-- MAX()
-- Maior encomenda
-- SELECT MAX(valor) AS maior_valor
-- FROM ENCOMENDAS;

-- MIN()
-- Menor encomenda
-- SELECT MIN(valor) AS menor_valor
-- FROM ENCOMENDAS;

-- Exercício Resolvido
-- Contar encomendas existentes
-- SELECT COUNT(*) AS total_encomendas
-- FROM ENCOMENDAS; 

-- Exercicios Propostos
-- 1. Calcular a média das encomendas.
-- 2. Mostrar o maior valor existente.
-- 3. Mostrar o menor valor existente.
-- 4. Somar todas as encomendas.

-- 1
SELECT AVG(valor) AS media
FROM ENCOMENDAS;

-- 2
SELECT MAX(valor) AS maior_valor
FROM ENCOMENDAS;

-- 3
SELECT MIN(valor) AS menor_valor
FROM ENCOMENDAS;

-- 4
SELECT COUNT(*) AS total_encomendas
FROM ENCOMENDAS; 

-- GROUP BY
-- Exercicio Resolvido
SELECT id_cliente, COUNT(*) AS quantidade
FROM ENCOMENDAS
GROUP BY id_cliente;

-- Exercicios Propostos
-- 1. Mostrar média de encomendas por cliente.
-- 2. Mostrar maior encomenda de cada cliente.
-- 3. Mostrar soma das encomendas por cliente.

-- 1
SELECT id_cliente, COUNT(*) AS quantidade
FROM ENCOMENDAS
GROUP BY id_cliente;

-- 2
SELECT MAX(valor) AS maior_valor
FROM ENCOMENDAS
Group by id_cliente;

-- 3
SELECT SUM(valor) AS total_vendas
FROM ENCOMENDAS
Group by id_cliente;


-- HAVING

-- Exemplo
SELECT id_cliente, SUM(valor) AS total
FROM ENCOMENDAS
GROUP BY id_cliente
HAVING SUM(valor) > 300;

-- Exercicio Resolvido
SELECT id_cliente, COUNT(*) AS quantidade
FROM ENCOMENDAS
GROUP BY id_cliente
HAVING COUNT(*) > 1;

-- Exercicios Propostos
-- 1. Mostrar clientes com total gasto superior a 200.
-- 2. Mostrar clientes com média superior a 150.
-- 3. Mostrar clientes com mais de duas encomendas. 

-- 1
SELECT id_cliente, SUM(valor) AS total
FROM ENCOMENDAS
GROUP BY id_cliente
HAVING SUM(valor) > 200;

SELECT id_cliente, AVG(valor) AS media
FROM ENCOMENDAS
GROUP BY id_cliente
HAVING AVG (valor) > 150;

-- 3 
SELECT id_cliente, COUNT(*) AS quantidade
FROM ENCOMENDAS
GROUP BY id_cliente
HAVING COUNT(*) > 2;