-- 1. Analise de Consultas SQL
-- Objetivo: usar EXPLAIN e EXPLAIN ANALYZE para entender como o PostgreSQL executa uma consulta.

-- Consulta inicial: localizar clientes por sobrenome.
EXPLAIN
SELECT *
FROM customer
WHERE last_name = 'SMITH';

EXPLAIN ANALYZE
SELECT *
FROM customer
WHERE last_name = 'SMITH';

-- O que observar no plano:
-- 1. Se aparece Seq Scan, o banco leu a tabela inteira.
-- 2. Se aparece Index Scan ou Bitmap Index Scan, o banco usou indice.
-- 3. Compare Planning Time e Execution Time.

-- Consulta com JOIN para analisar alugueis de um cliente.
EXPLAIN ANALYZE
SELECT c.customer_id, c.first_name, c.last_name, r.rental_id, r.rental_date
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
WHERE c.last_name = 'SMITH';
