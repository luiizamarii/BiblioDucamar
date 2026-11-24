-- ============================================================================
-- PROJETO: Sistema de Biblioteca Ducamar (vendas e empréstimos)
-- DESCRIÇÃO: Criação de Banco de Dados
-- Contexto: A biblioteca Ducamar foi criada com a intenção de facilitar o acesso gratuito de livros através de empréstimos para a comunidade escolar. 
-- Aderimos a um modelo seguro e prático para uma melhor experiência de nossos clientes, onde cada um possui seu próprio ID 
-- (número de identificação único) para deixarmos seus dados seguros e organizados em nosso sistema.

-- ============================================================================

DROP DATABASE IF EXISTS BibliotecaVendasDB;
CREATE DATABASE BibliotecaVendasDB;
USE BibliotecaVendasDB;

-- 1.
CREATE TABLE Cliente (
    idCliente INT NOT NULL PRIMARY KEY,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(125) NOT NULL,
    dataCadastro DATE NOT NULL
);

-- 2. 
CREATE TABLE Cliente_Telefone (
    idTelefone INT NOT NULL PRIMARY KEY,
    idCliente INT NOT NULL,
    numeroCelular VARCHAR(15) NOT NULL,
    tipoContato VARCHAR(20) NOT NULL DEFAULT 'Pessoal',
    CONSTRAINT fk_tel_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    CONSTRAINT chk_tipo_contato CHECK (tipoContato IN ('Pessoal', 'Comercial', 'Recado'))
);

-- 3. 
CREATE TABLE Genero (
    idGenero INT NOT NULL PRIMARY KEY,
    nomeGenero VARCHAR(50) NOT NULL UNIQUE,
    descricao VARCHAR(200) NOT NULL,
    faixaEtaria INT NOT NULL DEFAULT 0
);

-- 4. 
CREATE TABLE Livros (
    idLivro INT NOT NULL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    precoVenda DECIMAL(10, 2) NOT NULL,
    CONSTRAINT chk_preco_livro CHECK (precoVenda > 0)
);

-- 5.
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
CREATE TABLE Emprestimo (
    idEmprestimo INT NOT NULL PRIMARY KEY,
    comprovante VARCHAR(30) NOT NULL UNIQUE,
    dataHoraRetirada TIMESTAMP NOT NULL,
    idCliente INT NOT NULL,
    CONSTRAINT fk_emp_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- 7.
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

-- 8. 
CREATE TABLE Pedido (
    idPedido INT NOT NULL PRIMARY KEY,
    dataPedido DATE NOT NULL,
    valorTotal DECIMAL(10, 2) NOT NULL,
    idCliente INT NOT NULL,
    CONSTRAINT fk_ped_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    CONSTRAINT chk_valor_pedido CHECK (valorTotal > 0)
);