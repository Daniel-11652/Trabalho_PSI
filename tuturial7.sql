-- 1
SELECT nome, cidade
FROM clientes;

-- 2
SELECT *
FROM clientes
WHERE cidade = 'Porto';

-- 3
SELECT DISTINCT cidade
FROM clientes;

-- 4
SELECT *
FROM encomendas
ORDER BY valor DESC;

-- 5
SELECT COUNT(*) AS total_encomendas
FROM encomendas;

-- 6
SELECT SUM(valor) AS total_valor
FROM encomendas;

-- 7
SELECT AVG(valor) AS media_valor
FROM encomendas;

-- 8
SELECT cliente_id, SUM(valor) AS total_gasto
FROM encomendas
GROUP BY cliente_id;

-- 9	
SELECT clientes.nome, encomendas.id
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id;

-- 10
SELECT clientes.nome
FROM clientes
LEFT JOIN encomendas
ON clientes.id = encomendas.cliente_id
WHERE encomendas.id IS NULL;

-- 11
SELECT DISTINCT clientes.nome
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id
WHERE encomendas.valor > (
    SELECT AVG(valor)
    FROM encomendas
);

-- 12
SELECT nome
FROM clientes
WHERE cidade = 'Braga'

UNION

SELECT nome
FROM clientes
WHERE cidade = 'Porto';

--  A 
SELECT clientes.nome, COUNT(encomendas.id) AS num_encomendas
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id
GROUP BY encomendas.idcliente
ORDER BY num_encomendas DESC;

-- B
SELECT clientes.nome, SUM(encomendas.valor) AS total_gasto
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id
GROUP BY clientes.nome
HAVING SUM(encomendas.valor) > 300;

-- C 
SELECT nome
FROM clientes
WHERE id NOT IN (
    SELECT cliente_id
    FROM encomendas
);

-- D
SELECT clientes.nome, encomendas.valor
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id
WHERE encomendas.valor = (
    SELECT MAX(valor)
    FROM encomendas
);

-- E 
SELECT DISTINCT clientes.nome
FROM clientes
INNER JOIN encomendas
ON clientes.id = encomendas.cliente_id
WHERE encomendas.valor > (
    SELECT AVG(valor)
    FROM encomendas
);