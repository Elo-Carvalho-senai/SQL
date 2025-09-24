CREATE DATABASE BibliotecaEscolar;

USE BibliotecaEscolar;

CREATE TABLE Alunos(
    AlunosID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    DataNascimento DATE,
    Turma VARCHAR(10)
);

CREATE TABLE Livros(
    LivrosID INT AUTO_INCREMENT PRIMARY KEY,
    Titulo VARCHAR(100) NOT NULL,
    AnoPublicacao YEAR,
    AutorID INT,
    CategoriaID INT,
    FOREIGN KEY(AutorID) REFERENCES Autor(AutorID),
    FOREIGN KEY(CategoriaID) REFERENCES Categorias(CategoriaID)
);

ALTER TABLE Livros MODIFY COLUMN AnoPublicacao INT;

CREATE TABLE Categorias(
	CategoriaID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL
);

CREATE TABLE Autor(
AutorID INT AUTO_INCREMENT PRIMARY KEY,
Nome VARCHAR(100) NOT NULL
);

CREATE TABLE Emprestimo (
EmprestimoID INT AUTO_INCREMENT PRIMARY KEY,
LivrosID INT,
AlunosID INT,
DataEmp DATE,
DataDev DATE,
FOREIGN KEY(LivrosID) REFERENCES Livros(LivrosID),
FOREIGN KEY(AlunosID) REFERENCES Alunos(AlunosID)
);

ALTER TABLE Emprestimo MODIFY COLUMN DataEmp INT;
ALTER TABLE Emprestimo MODIFY COLUMN DataDev INT;


INSERT INTO Autor (Nome) VALUES 
('J.K Rowling'),
('George Orwell'),
('Machado de Assis');

INSERT INTO Categorias (Nome) VALUES
('Ficção'),
('Não-Ficção'),
('Infantil');

SELECT * from Autor;

SELECT * from Categorias;

INSERT INTO Livros (Titulo, AnoPublicacao, AutorID, CategoriaID) VALUES
('Harry Potter e a pedra filosofal', 1997, 1, 1),
('1984', 1949, 2, 1),
('Memórias póstumas de brás cubas', 1881, 3, 3);

INSERT INTO Alunos (Nome, DataNascimento, Turma) VALUES
('Ana Silva', '2005-03-15', '7A'),
('Pedro Oliveira', '2006-07-22', '8B'),
('Maria Oliveira', '2004-11-05', '9C');

INSERT INTO Emprestimo (LivrosID, AlunosID, DataEmp, DataDev) VALUES
(28, 1, 2024-08-01, 2024-08-15),
(29, 2, 2024-08-03, 2024-08-1),
(30, 3, 2024-08-05, 2024-08-19);

SELECT * from ;

SELECT * from Emprestimo;

ALTER TABLE Autor
ADD COLUMN Nacionalidade VARCHAR(50);

UPDATE Autor 
SET Nacionalidade = 'Brasileiro'
WHERE Nome = 'Machado de Assis';

UPDATE Autor 
SET Nacionalidade = 'Britânico'
WHERE Nome = 'George Orwell';

UPDATE Autor 
SET Nacionalidade = 'Britânica'
WHERE Nome = 'J.K Rowling';

USE BibliotecaEscolar;

INSERT INTO Autor (Nome) VALUES 
('Clarice Lispector');

INSERT INTO Autor (Nome, Nacionalidade) VALUES
('Clarice Lispector', 'Brasileira');

SELECT * from Autor;

SELECT * from Categorias;

INSERT INTO Categorias (CategoriaID, Nome) VALUES
(4, 'Contos');

SELECT * from Livros;

SELECT * from Emprestimo;

INSERT INTO Livros (Titulo, AnoPublicacao, AutorID, CategoriaID) VALUES
('Todos os contos', 2015, 5, 4);

INSERT INTO Alunos (Nome, DataNascimento, Turma) VALUES
('Elo Carvalho', '2008-08-27', '2A');

INSERT INTO Emprestimo (LivrosID, AlunosID, DataEmp, DataDev) VALUES
(31, 4, 2025-09-01, 2024-09-12);

UPDATE Livros
SET AnoPublicacao = 2025
WHERE Titulo = '1984';

UPDATE Alunos
SET Turma = '2A'
WHERE Nome = 'Ana Silva';

UPDATE Emprestimo
SET DataDev = 2024-09-12
WHERE LivrosId = 31;

DELETE FROM Emprestimo
WHERE AlunosID = 1;

DELETE FROM Alunos
WHERE Nome = 'Ana Silva';

SELECT * from Alunos;

SELECT * from Livros;

SELECT Nome, Nacionalidade
FROM Autor;

SELECT Nome
FROM Alunos
WHERE DataNascimento > 2005-12-31;

SELECT Titulo
FROM Livros
WHERE AnoPublicacao < 2000;

SELECT * from Emprestimo;

SELECT EmprestimoId
FROM Emprestimo
WHERE DataDev > 2025-09-12;

SELECT Nome, Turma
FROM Alunos
ORDER BY Nome ASC;


SELECT Titulo, AnoPublicacao
FROM Livros
ORDER BY AnoPublicacao DESC;

SELECT DataEmp, DataDev 
FROM Emprestimo;

SELECT Nome
FROM Alunos;

SELECT Titulo
FROM Livros;

SELECT Nome
From autor;

Select Titulo
from livros;

select titulo
from livros;

select nome
from categorias;

select * from autor;

INSERT INTO Autor (Nome, Nacionalidade) VALUES
('Sun Tzu', 'Chinesa');

INSERT INTO Livros (Titulo, AnoPublicacao, AutorID, CategoriaID) VALUES
('A arte da guerra', 500, 6, 2);

select * from livros;

update alunos
set turma = '8A'
where nome = 'Ana Silva';

update emprestimo
set DataDev = 2024-08-20
where AlunosID = 2;

delete from emprestimo
where alunosID = 2;

select * from categorias;

select * from livros;

insert into Categorias (CategoriaID, Nome) VALUES
(5, 'Poesia');

delete from categorias
where categoriaID = 5;
