-- 5. Particionamento de Dados
-- Objetivo: demonstrar particionamento por data.

-- A tabela payment da Pagila ja e particionada por RANGE(payment_date).
-- Consulte a estrutura:

SELECT
    parent.relname AS tabela_principal,
    child.relname AS particao
FROM pg_inherits
JOIN pg_class parent ON pg_inherits.inhparent = parent.oid
JOIN pg_class child ON pg_inherits.inhrelid = child.oid
WHERE parent.relname = 'payment'
ORDER BY child.relname;

-- Consulta que se beneficia do particionamento por data.
EXPLAIN ANALYZE
SELECT payment_id, customer_id, amount, payment_date
FROM payment
WHERE payment_date >= '2022-03-01'
  AND payment_date < '2022-04-01';

-- Exemplo conceitual para criar uma nova particao mensal.
-- Ajuste as datas conforme a necessidade real.

CREATE TABLE IF NOT EXISTS payment_p2022_08
PARTITION OF payment
FOR VALUES FROM ('2022-08-01') TO ('2022-09-01');

-- Justificativa:
-- Em tabelas grandes de pagamento, o particionamento por data evita varrer meses que nao fazem parte da consulta.
