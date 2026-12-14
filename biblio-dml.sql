-- ============================================================================
-- PROJETO: Sistema de Gestão de Biblioteca Comunitária / Acadêmica
-- ARQUIVO: script-dml.sql
-- DESCRIÇÃO: Carga inicial e histórico cronológico de operação do acervo,
--            cadastro de leitores, atualizações de rotina e expurgo de dados.
-- ============================================================================

USE BibliotecaDB;

-- ============================================================================
-- CENÁRIO 1 — O Planejamento das Estantes Antes da Inauguração
-- Faltando poucos dias para abrir as portas ao público, a equipe da biblioteca 
-- se reuniu entre caixas de papelão e estantes vazias para decidir como os 
-- livros seriam divididos no salão. Eles definiram 5 grandes seções temáticas 
-- e suas respectivas classificações indicativas para orientar tanto os leitores 
-- quanto o atendimento no balcão desde o primeiro dia.
-- ============================================================================

INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (1, 'Fantasia', 'Obras com elementos mágicos, mundos fictícios, mitologia e criaturas sobrenaturais.', 10);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (2, 'Romance', 'Narrativas focadas em relações humanas, dramas afetivos e amadurecimento emocional.', 12);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (3, 'Horror', 'Histórias destinadas a provocar medo, tensão psicológica e terror sobrenatural.', 16);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (4, 'Suspense', 'Tramas de investigação, tensão crescente, distopias e reviravoltas inesperadas.', 14);
INSERT INTO Genero (idGenero, nomeGenero, descricao, faixaEtaria) VALUES (5, 'Mistério', 'Enigmas policiais, crimes ocultos e investigação dedutiva de segredos.', 12);

-- ============================================================================
-- CENÁRIO 2 — A Chegada das Primeiras Caixas e o Etiquetamento
-- Com as estantes limpas e sinalizadas, o bibliotecário abriu as primeiras 
-- remessas do acervo, cadastrou os 5 títulos inaugurais no computador, colou 
-- as etiquetas na lombada e acomodou cada exemplar na sua seção certa para 
-- que os visitantes já encontrassem boas opções de leitura na abertura.
-- ============================================================================

INSERT INTO Livros (idLivro, titulo, autor) VALUES (1, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (2, '1984', 'George Orwell');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (3, 'A Culpa é das Estrelas', 'John Green');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (4, 'Percy Jackson e o Ladrão de Raios', 'Rick Riordan');
INSERT INTO Livros (idLivro, titulo, autor) VALUES (5, 'O Vidigal', 'John Gab');

INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (1, 1, 'Sim', '2026-02-25'); -- Foi direto para a estante de Fantasia; um dos mais procurados pelos jovens
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (2, 4, 'Sim', '2026-02-25'); -- Ficou na parte de Suspense; o pessoal sempre pega para trabalhos da escola e faculdade
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (3, 2, 'Sim', '2026-02-25'); -- Entrou na seção de Romance; ótimo para quem busca uma leitura mais leve e emocionante
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (4, 1, 'Sim', '2026-02-26'); -- Também na estante de Fantasia; ideal para incentivar quem está começando a pegar gosto pela leitura
INSERT INTO Livro_Genero (idLivro, idGenero, generoPrincipal, dataClassificacao) VALUES (5, 4, 'Sim', '2026-02-26'); -- Guardado na seção de Suspense; história nacional que chama atenção de quem gosta de drama urbano

-- ============================================================================
-- CENÁRIO 3 — O Mutirão da Semana de Inauguração e as Primeiras Carteirinhas
-- Nos dias 27 e 28 de fevereiro, a biblioteca promoveu um evento aberto ao 
-- bairro com café e roda de conversa para incentivar a leitura. Dez moradores 
-- e estudantes aproveitaram o mutirão para fazer a inscrição gratuita, tirar 
-- a carteirinha e deixar um telefone de contato para avisos de prazo e reserva.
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
-- CENÁRIO 4 — A Primeira Semana de Movimento e o Primeiro Atraso
-- Na primeira semana de março, o balcão começou a girar de verdade com os 5 
-- primeiros empréstimos domiciliares, todos com prazo padrão de 7 dias. Breno 
-- e Bruno leram rápido e devolveram tudo certinho; Maria Eduarda e Maria Luiza 
-- seguiram dentro do prazo, mas Jacinto acabou esquecendo a data de entrega 
-- de 'Harry Potter', gerando o primeiro alerta de atraso do sistema.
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

-- ============================================================================
-- CENÁRIO 5 — A Rotina de Atualizações e Regularizações no Balcão (UPDATES)
-- Na segunda semana de operação, o balcão virou um verdadeiro escritório de 
-- ajustes cadastrais. Jacinto apareceu para devolver o livro atrasado e teve 
-- a carteirinha bloqueada preventivamente; Ana Carolina corrigiu a grafia do 
-- sobrenome e mudou seu contato para pessoal; Breno atualizou o celular após 
-- ganhar um chip próprio; Maria Eduarda renovou seu empréstimo por mais uma 
-- semana e o bibliotecário atualizou o estado físico dos livros já devolvidos.
-- ============================================================================

-- 1. Tabela Cliente (PK: idCliente = 8): Bloqueio preventivo da carteirinha de Jacinto da Luz devido ao atraso na devolução
UPDATE Cliente
SET situacaoCarteirinha = 'Bloqueada'
WHERE idCliente = 8;

-- 2. Tabela Cliente (PK: idCliente = 4): Correção na grafia do sobrenome cadastral solicitada pela leitora no balcão
UPDATE Cliente
SET nome = 'Ana Carolina da Silva Bezerra'
WHERE idCliente = 4;

-- 3. Tabela Cliente_Telefone (PK: idTelefone = 6): Breno Gabriel adquiriu chip próprio e atualizou o contato de recado para pessoal
UPDATE Cliente_Telefone
SET numeroCelular = '81996669988', tipoContato = 'Pessoal'
WHERE idTelefone = 6;

-- 4. Tabela Cliente_Telefone (PK: idTelefone = 4): Ana Carolina adicionou o celular pessoal para receber alertas de reserva fora do horário comercial
UPDATE Cliente_Telefone
SET tipoContato = 'Pessoal'
WHERE idTelefone = 4;

-- 5. Tabela Livros (PK: idLivro = 2): Após a devolução de '1984', o bibliotecário atualizou seu estado de 'Novo' para 'Bom'
UPDATE Livros
SET estadoConservacao = 'Bom'
WHERE idLivro = 2;

-- 6. Tabela Livros (PK: idLivro = 3): Após a leitura e devolução de 'A Culpa é das Estrelas', o estado físico foi atualizado para 'Bom'
UPDATE Livros
SET estadoConservacao = 'Bom'
WHERE idLivro = 3;

-- 7. Tabela Emprestimo_Livros (PK composta: idEmprestimo = 3, idLivro = 1): Jacinto compareceu ao balcão, devolveu 'Harry Potter' e regularizou a pendência
UPDATE Emprestimo_Livros
SET statusDevolucao = 'Devolvido'
WHERE idEmprestimo = 3 AND idLivro = 1;

-- 8. Tabela Emprestimo_Livros (PK composta: idEmprestimo = 4, idLivro = 4): Maria Eduarda solicitou renovação por mais 7 dias de 'Percy Jackson'
UPDATE Emprestimo_Livros
SET dataDevolucaoPrevista = '2026-03-20'
WHERE idEmprestimo = 4 AND idLivro = 4;

-- ============================================================================
-- CENÁRIO 6 — A Reorganização das Estantes e Limpeza de Dados Ociosos (DELETES)
-- Ao fazer o balanço do acervo, a coordenação notou que as placas de 'Horror' 
-- e 'Mistério' continuavam apontando para prateleiras totalmente vazias, pois 
-- nenhuma doação desses gêneros havia chegado. Além disso, Carlos Eduardo 
-- passou na biblioteca avisando que havia desativado seu número antigo. Para 
-- manter o sistema enxuto e fiel à realidade, esses 3 registros foram removidos.
-- ============================================================================

-- 1. Exclusão da categoria 'Horror' (idGenero = 3), criada no planejamento inicial, mas sem nenhum exemplar no acervo
DELETE FROM Genero
WHERE idGenero = 3;

-- 2. Exclusão da categoria 'Mistério' (idGenero = 5), também sem exemplares catalogados, para reorganização física das estantes
DELETE FROM Genero
WHERE idGenero = 5;

-- 3. Exclusão do telefone de recado antigo (idTelefone = 1) de Carlos Eduardo, desativado após validação cadastral
DELETE FROM Cliente_Telefone
WHERE idTelefone = 1;
