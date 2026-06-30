-- 6. Monitoramento e Identificacao de Gargalos
-- Objetivo: listar consultas e metricas uteis para o DBA.

-- Tamanho das tabelas.
SELECT
    relname AS tabela,
    pg_size_pretty(pg_total_relation_size(relid)) AS tamanho_total
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;

-- Quantidade estimada de linhas por tabela.
SELECT
    relname AS tabela,
    n_live_tup AS linhas_estimadas,
    n_dead_tup AS linhas_mortas
FROM pg_stat_user_tables
ORDER BY n_live_tup DESC;

-- Verificar indices usados e pouco usados.
SELECT
    relname AS tabela,
    indexrelname AS indice,
    idx_scan AS vezes_usado
FROM pg_stat_user_indexes
ORDER BY idx_scan ASC;

-- Verificar sessoes ativas e possiveis consultas demoradas.
SELECT
    pid,
    state,
    now() - query_start AS tempo_em_execucao,
    query
FROM pg_stat_activity
WHERE state <> 'idle'
ORDER BY tempo_em_execucao DESC;

-- Verificar bloqueios.
SELECT
    locktype,
    relation::regclass AS tabela,
    mode,
    granted
FROM pg_locks
WHERE relation IS NOT NULL;

-- Justificativa:
-- O DBA acompanha tamanho, crescimento, consultas demoradas, locks e uso de indices
-- para antecipar gargalos antes que afetem os usuarios.
