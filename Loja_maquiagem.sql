CREATE DATABASE IF NOT EXISTS loja_de_maquiagem;
USE loja_de_maquiagem;

CREATE TABLE IF NOT EXISTS marcas (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nome_marca VARCHAR(100) NOT NULL UNIQUE,
    pais_origem VARCHAR(60),
    cruelty_free BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(80) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    id_marca INT NOT NULL,
    id_categoria INT NOT NULL,
    tonalidade VARCHAR(60),
    acabamento VARCHAR(50),
    preco DECIMAL(8,2) NOT NULL CHECK (preco > 0),
    quantidade_estoque INT NOT NULL DEFAULT 0 CHECK (quantidade_estoque >= 0)
);

USE loja_de_maquiagem;
SHOW COLUMNS FROM marcas;
