-- 2. Otimizacao de Indices
-- Objetivo: criar indices para colunas usadas em filtros e relacionamentos.

-- Verificar consulta antes do indice.
EXPLAIN ANALYZE
SELECT rental_id, rental_date, customer_id
FROM rental
WHERE customer_id = 100;

-- Indice para melhorar consultas por cliente na tabela rental.
CREATE INDEX IF NOT EXISTS idx_rental_customer_id
ON rental(customer_id);

-- Testar novamente depois do indice.
EXPLAIN ANALYZE
SELECT rental_id, rental_date, customer_id
FROM rental
WHERE customer_id = 100;

-- Indice composto para consultas por cliente e data.
CREATE INDEX IF NOT EXISTS idx_rental_customer_date
ON rental(customer_id, rental_date);

EXPLAIN ANALYZE
SELECT rental_id, rental_date, customer_id
FROM rental
WHERE customer_id = 100
  AND rental_date >= '2022-01-01'
  AND rental_date < '2022-08-01';

-- Justificativa:
-- O indice reduz a quantidade de linhas lidas quando a consulta filtra por customer_id
-- ou por customer_id junto com rental_date.
