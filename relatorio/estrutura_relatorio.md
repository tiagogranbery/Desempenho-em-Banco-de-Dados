# Estrutura do Relatorio

## 1. Introducao

Explique que desempenho em banco de dados influencia diretamente o tempo de resposta das aplicacoes, o consumo de CPU, memoria e disco, a escalabilidade e a experiencia dos usuarios.

## 2. Cenario escolhido

O cenario escolhido e um sistema de locadora de filmes. O sistema possui clientes, filmes, atores, categorias, estoque, alugueis, pagamentos, funcionarios e lojas.

## 3. SGBD utilizado

O SGBD escolhido foi o PostgreSQL, por ser um banco relacional robusto, gratuito, amplamente utilizado e com recursos nativos de analise de consultas, indices, particionamento, views materializadas e monitoramento.

## 4. Base de dados

Foi utilizada a base Pagila, uma base de exemplo para PostgreSQL. Ela representa uma locadora e permite demonstrar consultas reais com JOINs, filtros por data, agrupamentos, indices e particionamento.

## 5. Analise dos gargalos

Possiveis gargalos identificados:

- consultas com SELECT *;
- filtros em colunas sem indice;
- JOINs frequentes em relatorios;
- consultas por data em tabelas grandes;
- uso de funcoes em colunas filtradas;
- relatorios agregados executados repetidamente;
- falta de monitoramento de locks, consultas lentas e crescimento das tabelas.

## 6. Estrategias de otimizacao

Para cada um dos sete topicos, descreva:

- problema identificado;
- solucao proposta;
- justificativa tecnica;
- exemplo pratico;
- beneficio esperado.

## 7. Beneficios esperados

As otimizacoes propostas devem reduzir o tempo de resposta, diminuir leituras desnecessarias, melhorar o uso de CPU e disco, aumentar a escalabilidade e facilitar a manutencao do ambiente pelo DBA.

## 8. Conclusao

Conclua destacando que o DBA tem papel essencial na manutencao do desempenho, pois identifica gargalos, interpreta planos de execucao, cria indices, ajusta consultas, avalia modelagem, monitora recursos e planeja estrategias de escalabilidade.
