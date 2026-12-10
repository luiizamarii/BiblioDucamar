-- ============================================================================
-- PROJETO: Sistema de Gestão de Biblioteca
-- ARQUIVO: script-ddl.sql
-- DESCRIÇÃO: Criação da estrutura do banco de dados (DDL) com 7 tabelas,
-- chaves primárias, estrangeiras e restrições de negócio.
-- ============================================================================

-- Remove o banco caso já exista e cria uma nova estrutura limpa
DROP DATABASE IF EXISTS BibliotecaDB;
CREATE DATABASE BibliotecaDB;
USE BibliotecaDB;

-- 1. 
-- Armazena os dados principais dos clientes cadastrados na biblioteca
CREATE TABLE Cliente (
    idCliente INT NOT NULL PRIMARY KEY,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(125) NOT NULL,
    dataCadastro DATE NOT NULL
);

-- 2. 
-- Representa o atributo multivalorado CELULAR do modelo conceitual
CREATE TABLE Cliente_Telefone (
    idTelefone INT NOT NULL PRIMARY KEY,
    idCliente INT NOT NULL,
    numeroCelular VARCHAR(15) NOT NULL,
    tipoContato VARCHAR(20) NOT NULL DEFAULT 'Pessoal',
    CONSTRAINT fk_tel_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    CONSTRAINT chk_tipo_contato CHECK (tipoContato IN ('Pessoal', 'Comercial', 'Recado'))
);

-- 3. 
-- Armazena as categorias literárias disponíveis no catálogo
CREATE TABLE Genero (
    idGenero INT NOT NULL PRIMARY KEY,
    nomeGenero VARCHAR(50) NOT NULL UNIQUE,
    descricao VARCHAR(200) NOT NULL,
    faixaEtaria INT NOT NULL DEFAULT 0
);

-- 4. 
-- Armazena os títulos do acervo disponíveis para empréstimo
CREATE TABLE Livros (
    idLivro INT NOT NULL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL
);

-- 5. 
-- Resolve o relacionamento N:N entre Livros e Gênero
CREATE TABLE Livro_Genero (
    idLivro INT NOT NULL,
    idGenero INT NOT NULL,
    generoPrincipal VARCHAR(3) NOT NULL DEFAULT 'Sim',
    dataClassificacao DATE NOT NULL,
    PRIMARY KEY (idLivro, idGenero),
    CONSTRAINT fk_lg_livro FOREIGN KEY (idLivro) REFERENCES Livros(idLivro),
    CONSTRAINT fk_lg_genero FOREIGN KEY (idGenero) REFERENCES Genero(idGenero),
    CONSTRAINT chk_gen_principal CHECK (generoPrincipal IN ('Sim', 'Não'))
);

-- 6. 
-- Registra os comprovantes de empréstimos realizados pelos clientes
CREATE TABLE Emprestimo (
    idEmprestimo INT NOT NULL PRIMARY KEY,
    comprovante VARCHAR(30) NOT NULL UNIQUE,
    dataHoraRetirada TIMESTAMP NOT NULL,
    idCliente INT NOT NULL,
    CONSTRAINT fk_emp_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- 7. 
-- Resolve o relacionamento N:N entre Empréstimo e Livros, controlando prazos
CREATE TABLE Emprestimo_Livros (
    idEmprestimo INT NOT NULL,
    idLivro INT NOT NULL,
    dataDevolucaoPrevista DATE NOT NULL,
    statusDevolucao VARCHAR(20) NOT NULL DEFAULT 'Emprestado',
    PRIMARY KEY (idEmprestimo, idLivro),
    CONSTRAINT fk_el_emprestimo FOREIGN KEY (idEmprestimo) REFERENCES Emprestimo(idEmprestimo),
    CONSTRAINT fk_el_livro FOREIGN KEY (idLivro) REFERENCES Livros(idLivro),
    CONSTRAINT chk_status_dev CHECK (statusDevolucao IN ('Emprestado', 'Devolvido', 'Atrasado'))
);
