-- 3. Otimizacao de Consultas SQL
-- Objetivo: comparar consulta pouco eficiente com consulta mais seletiva.

-- Consulta menos eficiente: usa SELECT * e traz colunas desnecessarias.
EXPLAIN ANALYZE
SELECT *
FROM payment
WHERE customer_id = 100;

-- Consulta otimizada: traz apenas colunas usadas pela aplicacao.
EXPLAIN ANALYZE
SELECT payment_id, customer_id, amount, payment_date
FROM payment
WHERE customer_id = 100;

-- Exemplo evitando funcao aplicada na coluna filtrada.
-- Menos eficiente: DATE(payment_date) pode atrapalhar o uso de indice.
EXPLAIN ANALYZE
SELECT payment_id, amount, payment_date
FROM payment
WHERE DATE(payment_date) = '2022-03-15';

-- Melhor: usa intervalo de datas.
EXPLAIN ANALYZE
SELECT payment_id, amount, payment_date
FROM payment
WHERE payment_date >= '2022-03-15'
  AND payment_date < '2022-03-16';

-- Justificativa:
-- A consulta otimizada reduz trafego, leitura de dados e processamento.
