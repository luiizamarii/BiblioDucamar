-- ============================================================================
-- PROJETO: Sistema de Gestão de Livraria e Biblioteca
-- ARQUIVO: script-dml.sql
-- DESCRIÇÃO: Massa de dados cronológica baseada em cenários reais de operação.
-- ============================================================================

USE BibliotecaVendasDB;

-- ============================================================================
-- CENÁRIO 1 — Configuração Inicial e Gêneros Literários (Dados Base)
-- Antes de inaugurar a livraria/biblioteca, a administração cadastrou os 5
-- gêneros principais definidos no planejamento (Fantasia, Romance, Horror,
-- Suspense e Mistério) para organizar as estantes.
-- ============================================================================

INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (1, 'Fantasia', 'Obras com elementos mágicos, mundos fictícios e criaturas sobrenaturais.', 10);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (2, 'Romance', 'Narrativas focadas em relações humanas, dramas afetivos e desenvolvimento emocional.', 12);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (3, 'Horror', 'Histórias destinadas a provocar medo, tensão psicológica e terror sobrenatural.', 16);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (4, 'Suspense', 'Tramas de investigação, tensão crescente e reviravoltas inesperadas.', 14);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (5, 'Mistério', 'Enigmas policiais, crimes ocultos e resolução de segredos.', 12);


-- ============================================================================
-- CENÁRIO 2 — Formação do Acervo Inicial e Classificação por Gênero
-- Com as prateleiras prontas, o bibliotecário deu entrada nos 5 primeiros
-- títulos do catálogo, definindo preços de venda e vinculando cada obra aos
-- seus respectivos gêneros literários.
-- ============================================================================

INSERT INTO Livros (idLivro, titulo, autor, precoVenda) VALUES (1, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 59.90);
INSERT INTO Livros (idLivro, titulo, autor, precoVenda) VALUES (2, '1984', 'George Orwell', 49.90);
INSERT INTO Livros (idLivro, titulo, autor, precoVenda) VALUES (3, 'A Culpa é das Estrelas', 'John Green', 44.90);
INSERT INTO Livros (idLivro, titulo, autor, precoVenda) VALUES (4, 'Percy Jackson e o Ladrão de Raios', 'Rick Riordan', 49.90);
INSERT INTO Livros (idLivro, titulo, autor, precoVenda) VALUES (5, 'O Vidigal', 'John Gab', 54.90);

INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (1, 1, 'Sim', '2026-02-25'); -- Clássico de fantasia
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (2, 4, 'Sim', '2026-02-25'); -- Distopia com forte tensão política
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (3, 2, 'Sim', '2026-02-25'); -- Romance contemporâneo
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (4, 1, 'Sim', '2026-02-26'); -- Aventura mitológica e fantasia
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (5, 4, 'Sim', '2026-02-26'); -- Narrativa urbana de suspense e drama


-- ============================================================================
-- CENÁRIO 3 — Semana de Inauguração e Cadastro dos Primeiros Clientes
-- Entre os dias 27 e 28 de fevereiro de 2026, os primeiros 10 clientes
-- realizaram seus cadastros presenciais e no sistema para poderem comprar
-- livros ou realizar empréstimos, informando seus números de celular.
-- ============================================================================

INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (1, '11122233301', 'Carlos Eduardo Silva', '2026-02-27');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (2, '22233344402', 'Maria Fernanda Oliveira', '2026-02-27');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (3, '33344455503', 'João Pedro Santos', '2026-02-27');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (4, '44455566604', 'Ana Carolina da Silva Bezerril', '2026-02-27');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (5, '55566677705', 'Ana Luiza Ferreira dos Santos', '2026-02-28');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (6, '66677788806', 'Breno Gabriel do Nascimento Lins', '2026-02-28');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (7, '77788899907', 'Bruno Luiz da Silva', '2026-02-28');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (8, '88899900008', 'Jacinto da Luz Neto', '2026-02-28');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (9, '99900011109', 'Maria Eduarda Cavalcante Bezerra', '2026-02-28');
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (10, '10120230310', 'Maria Luiza do Nascimento Galdino', '2026-02-28');

INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (1, 1, '81991112201', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (2, 2, '81992223302', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (3, 3, '81993334403', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (4, 4, '81994445504', 'Comercial');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (5, 5, '81995556605', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (6, 6, '81996667706', 'Recado');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (7, 7, '81997778807', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (8, 8, '81998889908', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (9, 9, '81999990009', 'Pessoal');
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (10, 10, '81990001110', 'Pessoal');


-- ============================================================================
-- CENÁRIO 4 — Primeiras Vendas na Livraria (Início de Março/2026)
-- Na primeira semana de março, os clientes começaram a adquirir exemplares.
-- Carlos Eduardo comprou livros em dois dias seguidos; Maria Fernanda, Ana
-- Carolina e Ana Luiza também fecharam seus primeiros pedidos na loja.
-- ============================================================================

INSERT INTO Pedido (idPedido, dataPedido, valorTotal, idCliente) VALUES (101, '2026-03-01', 59.90, 1); -- Carlos comprou Harry Potter
INSERT INTO Pedido (idPedido, dataPedido, valorTotal, idCliente) VALUES (102, '2026-03-02', 49.90, 1); -- Carlos comprou 1984
INSERT INTO Pedido (idPedido, dataPedido, valorTotal, idCliente) VALUES (103, '2026-03-05', 44.90, 2); -- Maria Fernanda comprou A Culpa é das Estrelas
INSERT INTO Pedido (idPedido, dataPedido, valorTotal, idCliente) VALUES (104, '2026-03-06', 49.90, 4); -- Ana Carolina comprou Percy Jackson
INSERT INTO Pedido (idPedido, dataPedido, valorTotal, idCliente) VALUES (105, '2026-03-07', 54.90, 5); -- Ana Luiza comprou O Vidigal


-- ============================================================================
-- CENÁRIO 5 — Operação da Biblioteca: Empréstimos e Devoluções
-- Paralelamente às vendas, o balcão de empréstimos registrou 5 retiradas
-- com geração de comprovante único. Alguns clientes já devolveram dentro do
-- prazo, enquanto Jacinto da Luz atrasou a entrega e outros seguem lendo.
-- ============================================================================

INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (1, 'COMP-2026-001', '2026-03-03 10:15:00', 6);
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (2, 'COMP-2026-002', '2026-03-04 14:30:00', 7);
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (3, 'COMP-2026-003', '2026-03-05 09:45:00', 8);
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (4, 'COMP-2026-004', '2026-03-06 16:20:00', 9);
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (5, 'COMP-2026-005', '2026-03-07 11:00:00', 10);

INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (1, 2, '2026-03-10', 'Devolvido');  -- Breno pegou 1984 e devolveu no prazo
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (2, 3, '2026-03-11', 'Devolvido');  -- Bruno Luiz pegou A Culpa é das Estrelas e devolveu
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (3, 1, '2026-03-12', 'Atrasado');   -- Jacinto atrasou a devolução de Harry Potter
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (4, 4, '2026-03-13', 'Emprestado'); -- Maria Eduarda está lendo Percy Jackson
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (5, 5, '2026-03-14', 'Emprestado'); -- Maria Luiza está lendo O Vidigal