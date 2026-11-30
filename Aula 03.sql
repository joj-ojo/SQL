USE db_vendas; -- tem que selecionar o banco para realizar as consultas

SHOW TABLES; -- Mostra todas as tabelas do banco

DESCRIBE DIM_LOJA; -- visualiza a estretutura de uma tabela

SELECT * FROM dim_loja;

SELECT nome_loja, cidade FROM dim_loja;

SELECT nome_loja, cidade FROM dim_loja WHERE cidade = 'SAO PAULO'; -- também pode ser São Paulo, sao paulo ou Sao Paulo

SELECT @@collation_database; -- Aceita utf-8 nos dados salvos mas é insensitivo a acentos e  insensitivo ao case da letra (O comando serve para verificar como está configurado)

SELECT * FROM dim_loja WHERE cidade = 'SAO PAULO' order by canal ASC;

SELECT * FROM dim_loja WHERE cidade = 'SAO PAULO' order by canal DESC;

SELECT * FROM fato_vendas LIMIT 5; -- tras as primeiras 5 linhas

DESCRIBE dim_produto;

SELECT nome_produto, custo, custo + 10 AS Custo10 FROM dim_produto LIMIT 5; -- AS define o alias para mudar o nome da coluna onde o valor calculado sera mostrado

SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto
WHERE (custo + 10) < 500
LIMIT 50; 

SELECT id_venda, quantidade,
       quantidade / 2   AS divisao,
       quantidade DIV 2 AS divisao_inteira,
       quantidade % 2   AS resto
FROM fato_vendas
LIMIT 5;

SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física'; -- <> simboliza o diferente

-- AND (e) OR (ou) NOT (negação)

SELECT * FROM dim_cliente 
WHERE estado = 'sp' AND genero = 'feminino';

SELECT * FROM dim_cliente 
WHERE estado = 'sp' or estado = 'rj' AND genero = 'feminino';

SELECT * FROM dim_cliente
WHERE NOT estado = 'sp';

SELECT * FROM dim_cliente
WHERE NOT estado = 'sp' or estado = 'rj';

SELECT * FROM dim_cliente -- seleciona todos os clientes ONDE o estado e é sp OU rj e do genero feminino ordenado pelo nome
WHERE (estado = 'sp' or estado = 'rj') AND genero = 'feminino'
order by nome;

SELECT COUNT(nome) FROM dim_cliente -- conta todos os nomes de clientes ONDE o estado e é sp OU rj e do genero feminino ordenado pelo nome
WHERE (estado = 'sp' or estado = 'rj') AND genero = 'feminino'
order by nome;

SELECT * FROM dim_cliente
WHERE id_cliente IN(1, 3, 5, 50); -- busca os clientes que os ID atendem ao especificado

SELECT * FROM dim_cliente 
WHERE id_cliente BETWEEN 1 AND 50;

SELECT * FROM dim_cliente
WHERE id_cliente NOT IN(1, 3, 5, 50);

SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL -- trás os clientes com o id nulo 
LIMIT 5;

SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL; -- só trás correspondencia caso o id do cliente seja null como string 

-- Like -> VARCHAR para consulta de textoooo
-- Like 'ma%' retorna o que começa com MA
-- like '%ma% retorna onde tiver ma no nome
-- like '%ma" retorna onde tiver somente no final

SELECT nome
FROM dim_cliente
WHERE nome LIKE '%Ma';


SELECT nome_loja, estado FROM dim_loja
WHERE estado like 'S_';

SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;


/*Desafio 1: liste nome_produto e custo dos produtos da subcategoria 'Calçados'
 com custo entre 100 e 300, do mais barato para o mais caro.
 
Desafio 2: liste nome e estado das clientes (gênero Feminino) de SP ou do RJ.
Mostre só as 10 primeiras, em ordem alfabética.*/