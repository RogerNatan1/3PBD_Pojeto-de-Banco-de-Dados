USE academia_db;


-- A) Verificar se o aluno esta apto para entrar (matricula ativa, dentro da validade e com pagamento confirmado)

SELECT
    a.id AS id_aluno,
    a.nome AS nome_aluno,
    m.id AS id_matricula,
    s.nome AS servico,
    m.status AS status_matricula,
    m.data_validade,
    p.status AS status_pagamento
FROM aluno a
JOIN matricula m ON m.id_aluno = a.id
JOIN servicos s ON s.id = m.id_servicos
LEFT JOIN pagamento p ON p.id_matricula = m.id AND p.status = 'PAGO'
WHERE a.id = 1
  AND m.status = 'ATIVA'
  AND m.data_validade >= CURDATE()
  AND p.id IS NOT NULL;


-- B) Registrar entrada na roleta somente se houver matricula ativa, valida e paga

INSERT INTO registra_acesso (id_aluno, id_roleta, data_entrada, data_saida)
SELECT
    a.id,
    1,
    NOW(),
    NULL
FROM aluno a
JOIN matricula m ON m.id_aluno = a.id
JOIN pagamento p ON p.id_matricula = m.id
JOIN roleta r ON r.id = 1
WHERE a.id = 1
  AND m.status = 'ATIVA'
  AND m.data_validade >= CURDATE()
  AND p.status = 'PAGO'
  AND r.status = 'ATIVA';


-- C) Registrar saida do aluno na roleta (atualizando o ultimo acesso em aberto)

UPDATE registra_acesso
SET data_saida = NOW()
WHERE id_aluno = 1
  AND data_saida IS NULL
ORDER BY data_entrada DESC
LIMIT 1;


-- D) Agendamento de Treino

INSERT INTO serie_musculacao (id_aluno, nome, objetivo, descricao)
SELECT
    a.id,
    'Treino Agendado - Superiores (08/12/2026 15:00)',
    'Hipertrofia',
    201
FROM aluno a
JOIN matricula m ON m.id_aluno = a.id
WHERE a.id = 1
  AND m.status = 'ATIVA'
  AND m.data_validade >= CURDATE()
LIMIT 1;

-- E) Relatorio consolidado de acessos, planos e pagamentos

SELECT
    ra.id AS id_acesso,
    a.nome AS aluno,
    a.cpf,
    s.nome AS plano,
    m.status AS status_matricula,
    r.localizacao AS roleta,
    ra.data_entrada,
    ra.data_saida
FROM registra_acesso ra
JOIN aluno a ON a.id = ra.id_aluno
JOIN roleta r ON r.id = ra.id_roleta
LEFT JOIN matricula m ON m.id_aluno = a.id AND m.status = 'ATIVA'
LEFT JOIN servicos s ON s.id = m.id_servicos
ORDER BY ra.data_entrada DESC;
