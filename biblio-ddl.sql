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
-- ============================================================================
-- CENÁRIO DE EVOLUÇÃO — O Balanço da Primeira Quinzena e a Reforma das Fichas
-- Depois de duas semanas com as portas abertas, a coordenação reuniu a equipe 
-- no fim do expediente para avaliar o movimento. Eles perceberam dois gargalos 
-- práticos no balcão: faltava um jeito rápido de travar o empréstimo de quem 
-- atrasava muito a entrega, os nomes compostos de alguns leitores estavam 
-- sendo cortados na carteirinha e o bibliotecário precisava anotar se os livros 
-- voltavam inteiros ou precisando de reparo. Para resolver isso sem perder 
-- nenhum dado antigo, a estrutura das tabelas foi evoluída em produção.
-- ============================================================================

-- 1.1. Evolução da tabela Cliente:
-- Regra de negócio 1: Bloquear empréstimos de leitores com pendências ou atrasos graves.
ALTER TABLE Cliente
ADD COLUMN situacaoCarteirinha VARCHAR(20) NOT NULL DEFAULT 'Ativa',
ADD CONSTRAINT chk_situacao_carteirinha CHECK (situacaoCarteirinha IN ('Ativa', 'Bloqueada', 'Suspensa'));

-- Regra de negócio 2: Ampliar o campo de nome completo de 125 para 180 caracteres
-- para evitar cortes em nomes compostos extensos durante o cadastro no balcão.
ALTER TABLE Cliente
MODIFY COLUMN nome VARCHAR(180) NOT NULL;

-- 1.2. Evolução da tabela Livros:
-- Regra de negócio 3: Rastrear a condição física de cada exemplar após as
-- devoluções para encaminhar livros desgastados à oficina de restauração.
ALTER TABLE Livros
ADD COLUMN estadoConservacao VARCHAR(30) NOT NULL DEFAULT 'Novo',
ADD CONSTRAINT chk_estado_conservacao CHECK (estadoConservacao IN ('Novo', 'Bom', 'Desgastado', 'Em Restauração'));
