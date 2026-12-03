USE vendas_lab2_db;

-- TAREFA 01
SELECT id_pedido, id_produto, quantidade, total
FROM pedidos
WHERE (total/quantidade) >  25;

-- TAREFA 02
 SELECT nome_cliente, SUM(quantidade) AS quantidade_total
 FROM pedidos
 INNER JOIN clientes ON clientes.id_cliente = pedidos.id_cliente
 GROUP BY nome_cliente;

-- TAREFA 3 

SELECT produtos.nome_produto, SUM(pedidos.total) AS receita_total,
CASE
        WHEN SUM(total) >= 300 THEN 'Receita alta'
        ELSE 'Receita baixa'
    END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON produtos.id_produto = pedidos.id_produto
GROUP BY produtos.nome_produto;

-- TAREFA 4
SELECT clientes.nome_cliente, COUNT(pedidos.total) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.data_pedido >= '2023-01-01' AND pedidos.data_pedido < '2024-01-01'
GROUP BY nome_cliente
HAVING COUNT(pedidos.total) >=2;

-- TAREFA 5
SELECT pedidos.id_pedido, LEFT(clientes.nome_cliente, 3) AS nome_cliente_abreviado, produtos.nome_produto, pedidos.total
FROM pedidos
INNER JOIN produtos ON produtos.id_produto = pedidos.id_produto
INNER JOIN clientes ON clientes.id_cliente = pedidos.id_cliente
ORDER BY nome_produto, id_pedido ASC;

-- TAREFA 6 
SELECT LOWER(nome_produto) AS nome_produto_maiusculo, SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY nome_produto;


select * from pedidos;
select * from produtos;
select * from clientes;