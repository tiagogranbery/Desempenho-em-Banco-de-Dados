-- 7. Estrategias de Cache e Escalabilidade
-- Objetivo: mostrar formas de reduzir carga no banco e aumentar capacidade.

-- Exemplo de relatorio que pode ser cacheado/materializado.
EXPLAIN ANALYZE
SELECT
    c.name AS categoria,
    SUM(p.amount) AS total_receita
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
JOIN film_category fc ON fc.film_id = f.film_id
JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name
ORDER BY total_receita DESC;

-- A Pagila ja possui uma materialized view parecida: rental_by_category.
-- Ela funciona como cache no proprio banco.

EXPLAIN ANALYZE
SELECT category, total_sales
FROM rental_by_category
ORDER BY total_sales DESC;

-- Atualizacao do cache materializado:
REFRESH MATERIALIZED VIEW rental_by_category;

-- Estrategias que devem ser descritas no relatorio:
-- 1. Cache de aplicacao com Redis para consultas muito repetidas.
-- 2. Materialized views para relatorios pesados.
-- 3. Replicacao com uma instancia primaria para escrita e replicas para leitura.
-- 4. Balanceamento de carga para distribuir leituras.
-- 5. Separacao de consultas transacionais e analiticas.

-- Beneficio esperado:
-- Menor tempo de resposta, menos CPU no banco principal e maior disponibilidade.
