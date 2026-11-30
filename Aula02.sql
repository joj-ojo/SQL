-- Criar o banco de dados
CREATE DATABASE db_vendas;

USE db_vendas;

SHOW TABLES;

CREATE TABLE tb_clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY, -- Realiza a auto-numeração do ID, definido como chave primaria
    nome VARCHAR(100)  NOT NULL, -- Not Null não pode ficar em branco, campo obrigatório
    email VARCHAR(120) UNIQUE, -- Unique limita a inserção para não repetir dados pode se usar também INSERT IGNORE INTO para que nenhum dos valores possa ser duplicado em todos os campos da tabela
    cidade VARCHAR(60),
    estado VARCHAR(2),
    data_cadastro DATE -- guarda a data no formado ingles (ano-mes-dia)
);

INSERT INTO tb_clientes (nome, email, cidade, estado, data_cadastro)
VALUES ('Carla Mendes', 'carla.mendes@email.com', 'Belo Horizonte', 'MG', '2024-02-20'),
       ('Diego Ramos', 'diego.ramos@email.com', 'Curitiba', 'PR', '2024-03-08'),
       ('Elisa Prado', 'elisa.prado@email.com', 'São Paulo', 'SP', '2024-03-25'),
       ('Fábio Nunes', 'fabio.nunes@email.com', 'Salvador', 'BA', '2024-04-10'),
       ('Giovana Reis', 'giovana.reis@email.com', 'Recife', 'PE', '2024-05-02');
       
SELECT * FROM tb_clientes;

SELECT nome, cidade FROM tb_clientes; -- puxa só nome e cidade da tabela clientes

SELECT nome, cidade FROM tb_clientes WHERE estado = 'PE'; -- puxa só nome e cidade da tabela clientes onde o estado é igual a PE

SELECT * FROM tb_clientes ORDER BY cidade DESC; -- ordena por cidade (nesse caso de forma alfabetica) DESC classifica como decrescente 

UPDATE tb_clientes -- indica atualização na tabela selecionada
SET email = 'bruno.lima@email.com' -- em qual campo sera atualizado e a nova informação
WHERE id_cliente = 2; -- em qual clinte a informação deve ser atualizada pra não trocar de **todo mundo**

DELETE FROM tb_clientes -- exclua da tabela clientes
WHERE id_cliente = 2; -- onde o id do cliente é igual a 2



