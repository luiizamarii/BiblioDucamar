-- ============================================================================
-- PROJETO: Sistema de Gestão de Biblioteca Comunitária / Acadêmica
-- ARQUIVO: script-dml.sql
-- DESCRIÇÃO: Carga inicial e histórico cronológico de operação do acervo,
-- cadastro de leitores e controle de circulação (empréstimos).
-- ============================================================================

USE BibliotecaDB;

-- ============================================================================
-- CENÁRIO 1 — Curadoria Inicial e Catalogação de Gêneros Literários
-- Antes da abertura ao público, a equipe de biblioteconomia definiu as 5 
-- seções temáticas principais do salão de leitura para orientar a sinalização 
-- das estantes e a classificação indicativa do acervo.
-- ============================================================================

INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (1, 'Fantasia', 'Obras com elementos mágicos, mundos fictícios, mitologia e criaturas sobrenaturais.', 10);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (2, 'Romance', 'Narrativas focadas em relações humanas, dramas afetivos e amadurecimento emocional.', 12);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (3, 'Horror', 'Histórias destinadas a provocar medo, tensão psicológica e terror sobrenatural.', 16);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (4, 'Suspense', 'Tramas de investigação, tensão crescente, distopias e reviravoltas inesperadas.', 14);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (5, 'Mistério', 'Enigmas policiais, crimes ocultos e investigação dedutiva de segredos.', 12);

-- ============================================================================
-- CENÁRIO 2 — Organização das Estantes e Cadastro dos Primeiros Livros
-- Com as prateleiras prontas, o bibliotecário cadastrou no sistema os 5 
-- primeiros livros que chegaram para o acervo, colocou as etiquetas e 
-- separou cada um na sua seção certa para facilitar a vida de quem vem ler.
-- ============================================================================

INSERT INTO Livros (idLivro, titulo, autor) VALUES (1, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (2, '1984', 'George Orwell');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (3, 'A Culpa é das Estrelas', 'John Green');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (4, 'Percy Jackson e o Ladrão de Raios', 'Rick Riordan');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (5, 'O Vidigal', 'John Gab');

INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (1, 1, 'Sim', '2026-02-25'); -- Exemplar 01: Alta procura pelo público infantojuvenil na seção de Fantasia
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (2, 4, 'Sim', '2026-02-25'); -- Exemplar 02: Clássico distópico muito requisitado para leituras críticas e debates
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (3, 2, 'Sim', '2026-02-25'); -- Exemplar 03: Romance contemporâneo selecionado para o clube de leitura jovem
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (4, 1, 'Sim', '2026-02-26'); -- Exemplar 04: Obra introdutória de mitologia e aventura para novos leitores
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (5, 4, 'Sim', '2026-02-26'); -- Exemplar 05: Ficção nacional de tensão urbana voltada ao público jovem-adulto

-- ============================================================================
-- CENÁRIO 3 — Semana de Inauguração e Carteirinha dos Primeiros Leitores
-- Entre 27 e 28 de fevereiro de 2026, a biblioteca promoveu um mutirão de 
-- inscrição gratuita para emissão da carteirinha de leitor. Abaixo estão os 
-- perfis dos 10 primeiros usuários habilitados a retirar livros do acervo,
-- juntamente com seus contatos para avisos de vencimento e reserva.
-- ============================================================================

INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (1, '11122233301', 'Carlos Eduardo Silva', '2026-02-27'); -- Professor da rede local; cadastrou-se para usar o espaço de estudo silencioso
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (2, '22233344402', 'Maria Fernanda Oliveira', '2026-02-27'); -- Estudante universitária; busca clássicos da literatura e ficção distópica
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (3, '33344455503', 'João Pedro Santos', '2026-02-27'); -- Morador do bairro; frequentador assíduo da sala de periódicos e romances
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (4, '44455566604', 'Ana Carolina da Silva Bezerril', '2026-02-27'); -- Pesquisadora autônoma; informou telefone do trabalho para avisos de reserva
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (5, '55566677705', 'Ana Luiza Ferreira dos Santos', '2026-02-28'); -- Leitora voraz de fantasia; participou da roda de conversa na inauguração
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (6, '66677788806', 'Breno Gabriel do Nascimento Lins', '2026-02-28'); -- Estudante do ensino médio; deixou contato de recado para notificações de prazo
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (7, '77788899907', 'Bruno Luiz da Silva', '2026-02-28'); -- Leitor frequente; interessado em dramas contemporâneos e clubes do livro
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (8, '88899900008', 'Jacinto da Luz Neto', '2026-02-28'); -- Novo leitor da comunidade; primeiro contato com sagas de fantasia do acervo
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (9, '99900011109', 'Maria Eduarda Cavalcante Bezerra', '2026-02-28'); -- Estudante e entusiasta de mitologia; utiliza a biblioteca para leitura recreativa
INSERT INTO Cliente (idCliente, cpf, nome, dataCadastro) VALUES (10, '10120230310', 'Maria Luiza do Nascimento Galdino', '2026-02-28'); -- Leitora ativa de autores nacionais; acompanha as novidades do mural de aquisições

INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (1, 1, '81991112201', 'Pessoal'); -- WhatsApp principal para alertas de devolução
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (2, 2, '81992223302', 'Pessoal'); -- Contato direto para disponibilidade de reservas
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (3, 3, '81993334403', 'Pessoal'); -- Contato principal do leitor
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (4, 4, '81994445504', 'Comercial'); -- Preferência por contato em horário comercial
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (5, 5, '81995556605', 'Pessoal'); -- Contato para notificações do clube de leitura
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (6, 6, '81996667706', 'Recado'); -- Telefone de familiar responsável para avisos de prazo
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (7, 7, '81997778807', 'Pessoal'); -- Contato principal para comprovantes digitais
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (8, 8, '81998889908', 'Pessoal'); -- Número acionado pela equipe de cobrança amigável
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (9, 9, '81999990009', 'Pessoal'); -- Contato principal da leitora
INSERT INTO Cliente_Telefone (idTelefone, idCliente, numeroCelular, tipoContato) VALUES (10, 10, '81990001110', 'Pessoal'); -- Contato principal da leitora

-- ============================================================================
-- CENÁRIO 4 — Circulação do Acervo: Empréstimos, Prazos e Devoluções
-- Na primeira semana de funcionamento (início de março de 2026), o balcão de
-- atendimento registrou as 5 primeiras retiradas domiciliares (prazo padrão de
-- 7 dias corridos), emitindo protocolo único de empréstimo para cada leitor.
-- ============================================================================

INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (1, 'COMP-2026-001', '2026-03-03 10:15:00', 6); -- Retirada matinal feita por Breno Gabriel
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (2, 'COMP-2026-002', '2026-03-04 14:30:00', 7); -- Retirada vespertina feita por Bruno Luiz
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (3, 'COMP-2026-003', '2026-03-05 09:45:00', 8); -- Retirada feita por Jacinto da Luz na abertura do balcão
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (4, 'COMP-2026-004', '2026-03-06 16:20:00', 9); -- Retirada no fim da tarde feita por Maria Eduarda
INSERT INTO Emprestimo (idEmprestimo, comprovante, dataHoraRetirada, idCliente) VALUES (5, 'COMP-2026-005', '2026-03-07 11:00:00', 10); -- Retirada de sábado feita por Maria Luiza

INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (1, 2, '2026-03-10', 'Devolvido'); -- Breno concluiu a leitura de '1984' e devolveu o exemplar intacto no prazo
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (2, 3, '2026-03-11', 'Devolvido'); -- Bruno Luiz entregou 'A Culpa é das Estrelas' dentro do prazo de 7 dias
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (3, 1, '2026-03-12', 'Atrasado'); -- Jacinto ultrapassou a data prevista com 'Harry Potter'; aguardando notificação de retorno
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (4, 4, '2026-03-13', 'Emprestado'); -- Maria Eduarda segue dentro do prazo regular de leitura de 'Percy Jackson'
INSERT INTO Emprestimo_Livros (idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao) VALUES (5, 5, '2026-03-14', 'Emprestado'); -- Maria Luiza está com o exemplar de 'O Vidigal' em empréstimo ativo
