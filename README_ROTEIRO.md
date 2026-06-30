# Trabalho: Desempenho em Banco de Dados PostgreSQL

## Base escolhida

Use a base **Pagila**, uma base de exemplo para PostgreSQL inspirada no sistema de locadora de filmes. Ela possui clientes, filmes, atores, estoque, alugueis, pagamentos, funcionarios e lojas.

Arquivos da base:

- `base-pagila/pagila-schema.sql`
- `base-pagila/pagila-data.sql`

## Como importar no PostgreSQL

No pgAdmin:

1. Crie um banco chamado `pagila`.
2. Abra a ferramenta de consulta.
3. Execute primeiro o arquivo `pagila-schema.sql`.
4. Execute depois o arquivo `pagila-data.sql`.
5. Confirme se as tabelas apareceram em `Schemas > public > Tables`.

Pelo terminal, se tiver `psql` instalado:

```bash
createdb pagila
psql -d pagila -f base-pagila/pagila-schema.sql
psql -d pagila -f base-pagila/pagila-data.sql
```

## Cenario do trabalho

O cenario escolhido e um **sistema de locadora**, com controle de clientes, filmes, estoque, alugueis e pagamentos.

Como DBA, o objetivo e melhorar o desempenho de consultas usadas pela aplicacao, principalmente:

- busca de clientes;
- consulta de alugueis;
- relatorios de pagamento;
- relatorios por categoria de filme;
- consultas por periodo.

## Como executar os testes

Para cada topico do professor:

1. Execute a consulta "antes".
2. Execute `EXPLAIN ANALYZE`.
3. Registre o tempo exibido em `Execution Time`.
4. Aplique a melhoria proposta.
5. Execute a consulta "depois".
6. Compare o tempo antes e depois.

## Estrutura sugerida do relatorio

1. Introducao
2. Cenario escolhido
3. SGBD utilizado: PostgreSQL
4. Base de dados utilizada: Pagila
5. Papel do DBA
6. Analise dos gargalos
7. Estrategias de otimizacao
   - Analise de consultas SQL
   - Otimizacao de indices
   - Otimizacao de consultas SQL
   - Estrutura e modelagem
   - Particionamento
   - Monitoramento
   - Cache e escalabilidade
8. Beneficios esperados
9. Conclusao

## Observacao importante

Os tempos podem variar de acordo com o computador usado. O mais importante no trabalho e demonstrar o metodo: analisar, identificar gargalo, propor solucao, justificar tecnicamente e mostrar o resultado esperado.
