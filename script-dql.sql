-- ============================================================================
-- PROJETO:  Sistema de Gestão de Biblioteca
-- ARQUIVO: script-dql.sql
-- ============================================================================

USE BibliotecaDB;

-- ============================================================================
-- CENÁRIO DE INVESTIGAÇÃO 1 — Conferência Antes dos Ajustes Cadastrais
-- Antes de sair alterando fichas no sistema e correr o risco de mexer no 
-- cadastro errado, o atendente realizou uma varredura preventiva no banco. 
-- Essas consultas serviram para confirmar os identificadores exatos dos 
-- leitores com pendências, dos telefones desatualizados, dos livros devolvidos 
-- e dos empréstimos em andamento que precisavam de manutenção.
-- ============================================================================

-- Consulta 1: Localizar o ID do leitor com empréstimo em atraso (Jacinto) e da leitora com sobrenome a corrigir (Ana Carolina)
SELECT idCliente, cpf, nome, situacaoCarteirinha
FROM Cliente
WHERE idCliente IN (4, 8);
-- Resultado encontrado:
-- +-----------+-------------+--------------------------------+---------------------+
-- | idCliente | cpf         | nome                           | situacaoCarteirinha |
-- +-----------+-------------+--------------------------------+---------------------+
-- |         4 | 44455566604 | Ana Carolina da Silva Bezerril | Ativa               |
-- |         8 | 88899900008 | Jacinto da Luz Neto            | Ativa               |
-- +-----------+-------------+--------------------------------+---------------------+

-- Consulta 2: Localizar os IDs dos telefones de Breno Gabriel (Recado) e Ana Carolina (Comercial) para atualização de contato
SELECT idTelefone, idCliente, numeroCelular, tipoContato
FROM Cliente_Telefone
WHERE idCliente IN (4, 6);
-- Resultado encontrado:
-- +------------+-----------+---------------+-------------+
-- | idTelefone | idCliente | numeroCelular | tipoContato |
-- +------------+-----------+---------------+-------------+
-- |          4 |         4 | 81994445504   | Comercial   |
-- |          6 |         6 | 81996667706   | Recado      |
-- +------------+-----------+---------------+-------------+

-- Consulta 3: Localizar os IDs dos livros já devolvidos que precisam ter o estado de conservação atualizado de 'Novo' para 'Bom'
SELECT idLivro, titulo, estadoConservacao
FROM Livros
WHERE idLivro IN (2, 3);
-- Resultado encontrado:
-- +---------+-------------------------+-------------------+
-- | idLivro | titulo                  | estadoConservacao |
-- +---------+-------------------------+-------------------+
-- |       2 | 1984                    | Novo              |
-- |       3 | A Culpa é das Estrelas  | Novo              |
-- +---------+-------------------------+-------------------+

-- Consulta 4: Localizar as chaves compostas dos empréstimos com atraso (Jacinto) e com pedido de renovação (Maria Eduarda)
SELECT idEmprestimo, idLivro, dataDevolucaoPrevista, statusDevolucao
FROM Emprestimo_Livros
WHERE statusDevolucao IN ('Atrasado', 'Emprestado') AND idEmprestimo IN (3, 4);
-- Resultado encontrado:
-- +--------------+---------+-----------------------+-----------------+
-- | idEmprestimo | idLivro | dataDevolucaoPrevista | statusDevolucao |
-- +--------------+---------+-----------------------+-----------------+
-- |            3 |       1 | 2026-03-12            | Atrasado        |
-- |            4 |       4 | 2026-03-13            | Emprestado      |
-- +--------------+---------+-----------------------+-----------------+


-- ============================================================================
-- CENÁRIO DE INVESTIGAÇÃO 2 — Checagem de Segurança Antes da Faxina no Banco
-- Para não apagar nenhuma informação que estivesse presa a outro registro e 
-- evitar erros de integridade, a equipe auditou quais seções estavam realmente 
-- sem livros vinculados e confirmou o código exato do telefone desativado de 
-- Carlos Eduardo antes de autorizar a exclusão definitiva.
-- ============================================================================

-- Consulta 1: Identificar gêneros literários cadastrados na inauguração que não possuem nenhum livro vinculado
SELECT g.idGenero, g.nomeGenero, lg.idLivro
FROM Genero g
LEFT JOIN Livro_Genero lg ON g.idGenero = lg.idGenero
WHERE lg.idLivro IS NULL;
-- Resultado encontrado:
-- +----------+------------+---------+
-- | idGenero | nomeGenero | idLivro |
-- +----------+------------+---------+
-- |        3 | Horror     |    NULL |
-- |        5 | Mistério   |    NULL |
-- +----------+------------+---------+
-- Análise de Integridade: Como idLivro retornou NULL na tabela associativa Livro_Genero,
-- os registros idGenero = 3 e idGenero = 5 não possuem registros filhos dependentes,
-- podendo ser excluídos diretamente da tabela pai (Genero) sem violar Foreign Keys.

-- Consulta 2: Localizar o telefone de Carlos Eduardo (idCliente = 1) que será desativado
SELECT idTelefone, idCliente, numeroCelular, tipoContato
FROM Cliente_Telefone
WHERE idCliente = 1;
-- Resultado encontrado:
-- +------------+-----------+---------------+-------------+
-- | idTelefone | idCliente | numeroCelular | tipoContato |
-- +------------+-----------+---------------+-------------+
-- |          1 |         1 | 81991112201   | Pessoal     |
-- +------------+-----------+---------------+-------------+
-- Análise de Integridade: Cliente_Telefone é uma tabela filha (atributo multivalorado)
-- e não possui nenhuma tabela dependente abaixo dela. Exclusão direta via idTelefone = 1.


-- ============================================================================
-- CENÁRIO GERENCIAL — A Reunião Mensal da Diretoria da Biblioteca
-- Com o banco saneado e os dados atualizados, a coordenação pediu três 
-- relatórios estratégicos para avaliar o primeiro mês de funcionamento: 
-- acompanhar o histórico completo de circulação dos livros, identificar os 
-- leitores cadastrados que ainda não pegaram obras emprestadas para criar 
-- campanhas de incentivo e descobrir quais gêneros literários fazem mais sucesso.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 3.1. Relatório de Cruzamento Completo (INNER JOIN + ORDER BY)
-- Pergunta de Negócio: Quais são todas as movimentações de empréstimo já 
-- realizadas na biblioteca, exibindo o leitor, sua situação cadastral, o 
-- comprovante, o título retirado, a data de retirada e o status atual, 
-- ordenados da retirada mais recente para a mais antiga e pelo nome do leitor?
-- ----------------------------------------------------------------------------
SELECT 
    c.nome AS Leitor,
    c.situacaoCarteirinha AS Carteirinha,
    e.comprovante AS Protocolo,
    l.titulo AS Obra_Emprestada,
    e.dataHoraRetirada AS Data_Retirada,
    el.dataDevolucaoPrevista AS Previsao_Devolucao,
    el.statusDevolucao AS Status_Atual
FROM Cliente c
INNER JOIN Emprestimo e ON c.idCliente = e.idCliente
INNER JOIN Emprestimo_Livros el ON e.idEmprestimo = el.idEmprestimo
INNER JOIN Livros l ON el.idLivro = l.idLivro
ORDER BY e.dataHoraRetirada DESC, c.nome ASC;

-- Resultado tabular retornado:
-- +-----------------------------------+-------------+---------------+-----------------------------------+---------------------+--------------------+--------------+
-- | Leitor                            | Carteirinha | Protocolo     | Obra_Emprestada                   | Data_Retirada       | Previsao_Devolucao | Status_Atual |
-- +-----------------------------------+-------------+---------------+-----------------------------------+---------------------+--------------------+--------------+
-- | Maria Luiza do Nascimento Galdino | Ativa       | COMP-2026-005 | O Vidigal                         | 2026-03-07 11:00:00 | 2026-03-14         | Emprestado   |
-- | Maria Eduarda Cavalcante Bezerra  | Ativa       | COMP-2026-004 | Percy Jackson e o Ladrão de Raios | 2026-03-06 16:20:00 | 2026-03-20         | Emprestado   |
-- | Jacinto da Luz Neto               | Bloqueada   | COMP-2026-003 | Harry Potter e a Pedra Filosofal  | 2026-03-05 09:45:00 | 2026-03-12         | Devolvido    |
-- | Bruno Luiz da Silva               | Ativa       | COMP-2026-002 | A Culpa é das Estrelas            | 2026-03-04 14:30:00 | 2026-03-11         | Devolvido    |
-- | Breno Gabriel do Nascimento Lins  | Ativa       | COMP-2026-001 | 1984                              | 2026-03-03 10:15:00 | 2026-03-10         | Devolvido    |
-- +-----------------------------------+-------------+---------------+-----------------------------------+---------------------+--------------------+--------------+


-- ----------------------------------------------------------------------------
-- 3.2. Relatório de Ociosidade ou Pendências (LEFT JOIN + WHERE ... IS NULL)
-- Pergunta de Negócio: Quais leitores emitiram a carteirinha na inauguração
-- da biblioteca, mas ainda não retiraram nenhum livro para casa (utilizando
-- apenas o espaço de estudo local), e qual o contato cadastrado deles?
-- ----------------------------------------------------------------------------
SELECT 
    c.idCliente AS ID_Leitor,
    c.nome AS Nome_Leitor,
    c.dataCadastro AS Data_Inscricao,
    COALESCE(ct.numeroCelular, 'Sem telefone ativo') AS Contato
FROM Cliente c
LEFT JOIN Emprestimo e ON c.idCliente = e.idCliente
LEFT JOIN Cliente_Telefone ct ON c.idCliente = ct.idCliente
WHERE e.idEmprestimo IS NULL
ORDER BY c.dataCadastro ASC, c.nome ASC;

-- Resultado tabular retornado:
-- +-----------+-------------------------------+----------------+--------------------+
-- | ID_Leitor | Nome_Leitor                   | Data_Inscricao | Contato            |
-- +-----------+-------------------------------+----------------+--------------------+
-- |         4 | Ana Carolina da Silva Bezerra | 2026-02-27     | 81994445504        |
-- |         1 | Carlos Eduardo Silva          | 2026-02-27     | Sem telefone ativo |
-- |         3 | João Pedro Santos             | 2026-02-27     | 81993334403        |
-- |         2 | Maria Fernanda Oliveira       | 2026-02-27     | 81992223302        |
-- |         5 | Ana Luiza Ferreira dos Santos | 2026-02-28     | 81995556605        |
-- +-----------+-------------------------------+----------------+--------------------+


-- ----------------------------------------------------------------------------
-- 3.3. Relatório de Indicadores e Agrupamento (INNER JOIN + GROUP BY + Agregação)
-- Pergunta de Negócio: Qual é o volume de exemplares catalogados e o total de 
-- empréstimos realizados por gênero literário ativo, além da data de retirada 
-- mais recente em cada seção, ordenados pelo gênero mais emprestado?
-- ----------------------------------------------------------------------------
SELECT 
    g.nomeGenero AS Genero_Literario,
    COUNT(DISTINCT l.idLivro) AS Qtd_Titulos_Acervo,
    COUNT(el.idEmprestimo) AS Total_Emprestimos,
    MAX(DATE(e.dataHoraRetirada)) AS Ultima_Retirada
FROM Genero g
INNER JOIN Livro_Genero lg ON g.idGenero = lg.idGenero
INNER JOIN Livros l ON lg.idLivro = l.idLivro
INNER JOIN Emprestimo_Livros el ON l.idLivro = el.idLivro
INNER JOIN Emprestimo e ON el.idEmprestimo = e.idEmprestimo
GROUP BY g.idGenero, g.nomeGenero
ORDER BY Total_Emprestimos DESC, g.nomeGenero ASC;

-- Resultado tabular retornado:
-- +------------------+--------------------+-------------------+-----------------+
-- | Genero_Literario | Qtd_Titulos_Acervo | Total_Emprestimos | Ultima_Retirada |
-- +------------------+--------------------+-------------------+-----------------+
-- | Fantasia         |                  2 |                 2 | 2026-03-06      |
-- | Suspense         |                  2 |                 2 | 2026-03-07      |
-- | Romance          |                  1 |                 1 | 2026-03-04      |
-- +------------------+--------------------+-------------------+-----------------+

