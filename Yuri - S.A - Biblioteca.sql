CREATE DATABASE IF NOT EXISTS SistemaBibliotecaYuri;

USE SistemaBibliotecaYuri;

CREATE TABLE usuarios (
id_usuario INT AUTO_INCREMENT PRIMARY KEY,
nome_usuario VARCHAR(100),
cpf_usuario VARCHAR(11),
contato_usuario VARCHAR(14),
situacao_usuario VARCHAR(100)
);

INSERT INTO usuarios (nome_usuario, cpf_usuario, contato_usuario, situacao_usuario)
VALUES ('Lucas Inácio', '76095430380', '(31) 998754946', 'Dentro do prazo'),
('Marcos Almeida', '32043097654', '(31) 993274089', 'Devendo livro'),
('Júlia Abraão', '35697834280', '(31) 993456783', 'Em dia'),
('Clara Dias', '49456712130', '(31) 967234590', 'Devendo livro'),
('Pedro Macedo', '09456712930', '(31) 967254590', 'Devendo livro'),
('Luiza Mattos', '59456715130', '(31) 964234590', 'Em dia'),
('Sofia Calisto', '39456612130', '(31) 967234580', 'Dentro do prazo'),
('Joâo Mendes', '19456312130', '(31) 96334590', 'Dentro do prazo');

SELECT * FROM usuarios; -- Mostrando todos os dados da tabela "usuarios"

SELECT * FROM usuarios WHERE situacao_usuario = 'Dentro do prazo';
SELECT * FROM usuarios WHERE situacao_usuario = 'Em dia';
SELECT * FROM usuarios WHERE situacao_usuario = 'Devendo livro';

CREATE TABLE livros (
id_livro INT AUTO_INCREMENT PRIMARY KEY,
nome_livro VARCHAR(100),
autor_livro VARCHAR(100),
ano_publicacao INT,
genero_livro VARCHAR(100)
);

INSERT INTO livros (nome_livro, autor_livro, ano_publicacao, genero_livro)
VALUES
('1984', 'George Orwell', 1949, 'Distopia'),
('O Senhor dos Anéis', 'J.R.R. Tolkien', 1954, 'Fantasia'),
('A Revolução dos Bichos', 'George Orwell', 1945, 'Sátira Política'),
('Duna', 'Frank Herbert', 1965, 'Ficção Científica'),
('O Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasia'),
('Fahrenheit 451', 'Ray Bradbury', 1953, 'Distopia'),
('O Mágico de Oz', 'L. Frank Baum', 1900, 'Fantasia'),
('IT', 'Stephen King', 1986, 'Terror'),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Aventura'),
('Harry Potter e a Câmara Secreta', 'J.K. Rowling', 1998, 'Aventura'),
('Moby Dick', 'Herman Melville', 1851, 'Drama psicológico'),
('O Conto da Aia', 'Margaret Atwood', 1985, 'Ficção distópica');

DELETE FROM livros WHERE id_livro = 10;


SELECT * FROM livros ORDER BY nome_livro ASC; -- Mostrando todos os dados da tabela "livros" em ordem alfabética.
SELECT COUNT(*) AS quantidade_de_livroa FROM livros; -- Mostra o número total de livros. 
SELECT * FROM livros WHERE ano_publicacao > 1900; -- Mostrando todos os livros lançados após 1900.
SELECT * FROM livros WHERE genero_livro = 'Distopia'; -- Mostrando todos os livros do gênero "Disptopia".
SELECT * FROM livros WHERE genero_livro = 'Aventura'; -- Mostrando todos os livros do gênero "Aventura".
SELECT * FROM livros WHERE genero_livro = 'Ficção Científica'; -- Mostrando todos os livros do gênero "ficção Científica".
SELECT * FROM livros WHERE autor_livro = 'George Orwell'; -- Mostrando todos os livros que possuam "George Orwell" como autor.
SELECT * FROM livros WHERE autor_livro = 'J.R.R. Tolkien'; -- Mostrando todos os livros que possuam "J.R.R> Tolkien" como autor.

CREATE TABLE emprestimos (
id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
data_emprestimo VARCHAR(100)
);

INSERT INTO emprestimos (data_emprestimo)
VALUES ('02/11/2025'),
('05/11/2025'),
('09/11/2025'),
('11/11/2025'),
('14/11/2025'),
('18/11/2025'),
('23/11/2025'),
('29/11/2025');

SELECT * FROM emprestimos; -- Mostrando todos os dados da tabela "emprestimos"

CREATE TABLE devolucoes (
id_devolucao INT AUTO_INCREMENT PRIMARY KEY,
data_devolucao VARCHAR(100)
);

INSERT INTO devolucoes (data_devolucao)
VALUES ('17/11/2025'),
('20/11/2025'),
('24/11/2025'),
('26/11/2025'),
('29/11/2025'),
('03/12/2025'),
('08/12/2025'),
('14/12/2025');

SELECT * FROM devolucoes; -- Mostrando todos os dados da tabela "devolucoes"

CREATE TABLE emprestimo_usuario (
id_emprestimo_usuario INT AUTO_INCREMENT PRIMARY KEY,
id_usuario INT NOT NULL,
id_emprestimo INT NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES usuarios (id_usuario),
FOREIGN KEY (id_emprestimo) REFERENCES emprestimos (id_emprestimo)
); -- Relacionamento entre usuário e o empréstimo

INSERT INTO emprestimo_usuario (id_usuario, id_emprestimo)
VALUES (1, 2),
(2, 3),
(3, 4),
(4, 7),
(5, 5),
(6, 8),
(7, 6),
(8, 1);

CREATE TABLE devolucao_usuario (
id_devolucao_usuario INT AUTO_INCREMENT PRIMARY KEY,
id_usuario INT NOT NULL,
id_devolucao INT NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES usuarios (id_usuario),
FOREIGN KEY (id_devolucao) REFERENCES devolucoes (id_devolucao)
); -- Relacionamento entre usuário e a devolução do livro.

INSERT INTO devolucao_usuario (id_usuario, id_devolucao)
VALUES (1, 2),
(2, 3),
(3, 4),
(4, 7),
(5, 5),
(6, 8),
(7, 6),
(8, 1);

CREATE TABLE emprestimo_livro (
id_emprestimo_livro INT AUTO_INCREMENT PRIMARY KEY,
id_livro INT NOT NULL,
id_emprestimo INT NOT NULL,
FOREIGN KEY (id_livro) REFERENCES livros (id_livro),
FOREIGN KEY (id_emprestimo) REFERENCES emprestimos (id_emprestimo)
); -- Relacionamento entre o emprestimo e os livros.

INSERT INTO emprestimo_livro (id_livro, id_emprestimo)
VALUES (2, 1),
(3, 2),
(4, 3),
(7, 4),
(5, 5),
(10, 6),
(12, 7),
(11, 8);

CREATE TABLE devolucao_livro (
id_devolucao_livro INT AUTO_INCREMENT PRIMARY KEY,
id_livro INT NOT NULL,
id_devolucao INT NOT NULL,
FOREIGN KEY (id_livro) REFERENCES livros (id_livro),
FOREIGN KEY (id_devolucao) REFERENCES devolucoes (id_devolucao)
); -- Relacionamento entre a devolução e os livros.

INSERT INTO devolucao_livro (id_livro, id_devolucao)
VALUES (2, 1),
(3, 2),
(4, 3),
(7, 4),
(5, 5),
(10, 6),
(12, 7),
(11, 8);

SELECT -- Mostra o nome do cliente, o nome do livro que ele alugou e a data que o empréstimo foi realizado
	nome_usuario, nome_livro, data_emprestimo
FROM 
	usuarios u
JOIN 
	emprestimo_usuario eu ON u.id_usuario = eu.id_usuario
JOIN
	emprestimos e ON e.id_emprestimo = eu.id_emprestimo
JOIN
	emprestimo_livro el ON el.id_emprestimo = e.id_emprestimo
JOIN
	livros l ON l.id_livro = el.id_livro; 