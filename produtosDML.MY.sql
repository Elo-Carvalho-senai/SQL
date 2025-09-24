CREATE DATABASE ProdutosExemplo;

USE ProdutosExemplo;

CREATE TABLE Produtos(
    ID INT PRIMARY KEY,
    NomeProduto VARCHAR(100) NOT NULL,
    Preco DECIMAL(10, 2) NOT NULL,
    Estoque INT NOT NULL
);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (101, 'Teclado', 250.00, 50);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (102, 'Mouse', 120.00, 100);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (103, 'Cabo USB', 15.00, 0);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (104, 'Monitor', 1200.00, 30);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (105, 'Headset', 350.00, 75);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (106, 'WebCam', 280.00, 60);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (107, 'Cadeira', 950.00, 20);

INSERT INTO Produtos (ID, NomeProduto, Preco, Estoque)
VALUES (108, 'Suporte', 80.00, 150);

UPDATE Produtos
SET Preco = 270.00
WHERE ID = 101;

UPDATE Produtos
SET Estoque = 80, Preco = 115.00
WHERE NomeProduto = 'Mouse';

DELETE FROM Produtos 
WHERE ID = 102;

DELETE FROM Produtos 
WHERE Estoque = 0;

SELECT * 
FROM Produtos;

SELECT NomeProduto, Preco
FROM Produtos;

SELECT NomeProduto, Preco, Estoque
FROM Produtos;
WHERE Preco > 150.00;

SELECT NomeProduto, Estoque
FROM Produtos;
WHERE Estoque < 100
ORDER BY NomeProduto ASC;
