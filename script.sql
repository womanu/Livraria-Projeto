-- Cria o banco da livraria
CREATE DATABASE dblivraria;
USE dblivraria;

-- Tabela dos usuários (login)
CREATE TABLE login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NULL,
    senhahash VARCHAR(255) NOT NULL
);

-- Tabela dos livros
CREATE TABLE livro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT NULL,
    valor DECIMAL(10,2) NOT NULL
);