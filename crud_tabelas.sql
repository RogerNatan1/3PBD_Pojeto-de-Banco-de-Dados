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


-- ==========================================
-- TABELA: serie_musculacao
-- ==========================================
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