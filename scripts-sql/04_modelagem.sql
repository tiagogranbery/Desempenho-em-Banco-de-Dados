-- 4. Estrutura e Modelagem do Banco
-- Objetivo: analisar a modelagem e propor uma melhoria estrutural.

-- A base Pagila e normalizada: cliente, endereco, cidade e pais ficam em tabelas separadas.
-- Isso evita repeticao de dados, mas relatorios podem exigir varios JOINs.

EXPLAIN ANALYZE
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       a.address,
       ci.city,
       co.country
FROM customer c
JOIN address a ON a.address_id = c.address_id
JOIN city ci ON ci.city_id = a.city_id
JOIN country co ON co.country_id = ci.country_id
WHERE co.country = 'Brazil';

-- Proposta de otimizacao estrutural:
-- Para relatorios frequentes, criar uma VIEW ou MATERIALIZED VIEW com os dados prontos.

CREATE MATERIALIZED VIEW IF NOT EXISTS mv_customer_location AS
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       a.address,
       ci.city,
       co.country
FROM customer c
JOIN address a ON a.address_id = c.address_id
JOIN city ci ON ci.city_id = a.city_id
JOIN country co ON co.country_id = ci.country_id;

CREATE INDEX IF NOT EXISTS idx_mv_customer_location_country
ON mv_customer_location(country);

EXPLAIN ANALYZE
SELECT customer_id, first_name, last_name, address, city, country
FROM mv_customer_location
WHERE country = 'Brazil';

-- Quando os dados de origem mudarem:
-- REFRESH MATERIALIZED VIEW mv_customer_location;

-- Justificativa:
-- A materialized view pode reduzir JOINs repetidos em relatorios consultados com frequencia.
