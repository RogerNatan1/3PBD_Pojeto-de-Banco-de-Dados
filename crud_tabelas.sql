USE academia_db;

-- TABELA: aluno
-- Inclusao
INSERT INTO aluno (nome, cpf, data_nascimento, telefone, senha)
VALUES ('Lucas Silva', '123.456.789-00', '1998-05-14', '21999998888', 'senha_hash_123');

-- Selecao
SELECT * FROM aluno;
SELECT * FROM aluno WHERE id = 1;

-- Alteracao
UPDATE aluno
SET telefone = '21988887777', senha = 'nova_senha_hash_456'
WHERE id = 1;

-- Exclusao
DELETE FROM aluno
WHERE id = 1;


-- TABELA: servicos
-- Inclusao
INSERT INTO servicos (nome, descricao, valor)
VALUES ('Plano Mensal Musculacao', 'Acesso livre a musculacao por 30 dias', 120.00);

-- Selecao
SELECT * FROM servicos;
SELECT * FROM servicos WHERE id = 1;

-- Alteracao
UPDATE servicos
SET valor = 135.00, descricao = 'Acesso livre a musculacao e area cardio por 30 dias'
WHERE id = 1;

-- Exclusao
DELETE FROM servicos
WHERE id = 1;


-- TABELA: matricula
-- Inclusao
INSERT INTO matricula (id_aluno, id_servicos, data_matricula, data_validade, status)
VALUES (1, 1, '2026-12-01', '2026-12-31', 'ATIVA');

-- Selecao
SELECT * FROM matricula;
SELECT * FROM matricula WHERE id_aluno = 1;

-- Alteracao
UPDATE matricula
SET data_validade = '2027-01-31', status = 'ATIVA'
WHERE id = 1;

-- Exclusao
DELETE FROM matricula
WHERE id = 1;


-- TABELA: pagamento
-- Inclusao
INSERT INTO pagamento (id_matricula, data_pagamento, valor, forma, status)
VALUES (1, '2026-12-01 10:30:00', 120.00, 'PIX', 'PAGO');

-- Selecao
SELECT * FROM pagamento;
SELECT * FROM pagamento WHERE id_matricula = 1;

-- Alteracao
UPDATE pagamento
SET status = 'PAGO', forma = 'CARTAO'
WHERE id = 1;

-- Exclusao
DELETE FROM pagamento
WHERE id = 1;


-- TABELA: roleta
-- Inclusao
INSERT INTO roleta (localizacao, status)
VALUES ('Entrada Principal', 'ATIVA');

-- Selecao
SELECT * FROM roleta;
SELECT * FROM roleta WHERE status = 'ATIVA';

-- Alteracao
UPDATE roleta
SET status = 'MANUTENCAO'
WHERE id = 1;

-- Exclusao
DELETE FROM roleta
WHERE id = 1;


-- TABELA: registra_acesso
-- Inclusao
INSERT INTO registra_acesso (id_aluno, id_roleta, data_entrada, data_saida)
VALUES (1, 1, '2026-12-07 08:00:00', NULL);

-- Selecao
SELECT * FROM registra_acesso;
SELECT * FROM registra_acesso WHERE id_aluno = 1;

-- Alteracao
UPDATE registra_acesso
SET data_saida = '2026-12-07 09:30:00'
WHERE id = 1;

-- Exclusao
DELETE FROM registra_acesso
WHERE id = 1;


-- TABELA: avaliacao_fisica
-- Inclusao
INSERT INTO avaliacao_fisica (data_agendamento, peso, altura, percentual_gordura, observacoes, id_aluno)
VALUES ('2026-12-10 14:00:00', 78.5, 1.78, 16, 'Avaliacao inicial', 1);

-- Selecao
SELECT * FROM avaliacao_fisica;
SELECT * FROM avaliacao_fisica WHERE id_aluno = 1;

-- Alteracao
UPDATE avaliacao_fisica
SET peso = 77.2, percentual_gordura = 15, observacoes = 'Evolucao positiva'
WHERE id = 1;

-- Exclusao
DELETE FROM avaliacao_fisica
WHERE id = 1;


-- TABELA: serie_musculacao
-- Inclusao
INSERT INTO serie_musculacao (id_aluno, nome, objetivo, descricao)
VALUES (1, 'Treino A - Peito e Triceps', 'Hipertrofia', 101);

-- Selecao
SELECT * FROM serie_musculacao;
SELECT * FROM serie_musculacao WHERE id_aluno = 1;

-- Alteracao
UPDATE serie_musculacao
SET nome = 'Treino A - Peito, Ombro e Triceps', objetivo = 'Hipertrofia e Forca'
WHERE id = 1;

-- Exclusao
DELETE FROM serie_musculacao
WHERE id = 1;
