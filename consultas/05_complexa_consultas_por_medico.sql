-- ============================================================
-- Consulta 5 — Consulta Complexa (JOIN + GROUP BY + Subquery)
-- Objetivo: Quantidade de consultas por médico, destacando
--           médicos com quantidade acima da média geral.
-- ============================================================

SELECT
    m.nome              AS medico,
    m.crm,
    em.nome             AS especialidade,
    COUNT(c.id)         AS total_consultas
FROM medico m
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
INNER JOIN horario_atendimento ha
    ON ha.id_medico = m.id
INNER JOIN consulta c
    ON c.id_horario_atendimento = ha.id
WHERE
    c.status = 'agendada'
GROUP BY
    m.id,
    m.nome,
    m.crm,
    em.nome
ORDER BY
    total_consultas DESC;

-- Parte B: Médicos com quantidade de consultas ACIMA da média
-- (demonstra uso de subquery com HAVING)
SELECT
    m.nome              AS medico,
    m.crm,
    em.nome             AS especialidade,
    COUNT(c.id)         AS total_consultas
FROM medico m
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
INNER JOIN horario_atendimento ha
    ON ha.id_medico = m.id
INNER JOIN consulta c
    ON c.id_horario_atendimento = ha.id
WHERE
    c.status = 'agendada'
GROUP BY
    m.id,
    m.nome,
    m.crm,
    em.nome
HAVING COUNT(c.id) > (
    -- Subquery: calcula a média de consultas agendadas por médico
    SELECT AVG(sub.total)
    FROM (
        SELECT COUNT(c2.id) AS total
        FROM medico m2
        INNER JOIN horario_atendimento ha2
            ON ha2.id_medico = m2.id
        INNER JOIN consulta c2
            ON c2.id_horario_atendimento = ha2.id
        WHERE c2.status = 'agendada'
        GROUP BY m2.id
    ) sub
)
ORDER BY
    total_consultas DESC;

-- Resultado esperado (Parte A) com dados de exemplo:
-- ┌─────────────────────────┬────────────────┬───────────────┬─────────────────┐
-- │ medico                  │ crm            │ especialidade │ total_consultas │
-- ├─────────────────────────┼────────────────┼───────────────┼─────────────────┤
-- │ Dra. Ana Clara Souza    │ CRM-SP 123456  │ Cardiologia   │ 2               │
-- │ Dr. Carlos Eduardo Lima │ CRM-SP 234567  │ Cardiologia   │ 1               │
-- │ Dra. Beatriz Ferreira   │ CRM-SP 345678  │ Dermatologia  │ 1               │
-- │ Dr. Daniel Oliveira     │ CRM-SP 456789  │ Ortopedia     │ 1               │
-- └─────────────────────────┴────────────────┴───────────────┘─────────────────┘
--
-- Média = (2+1+1+1) / 4 = 1.25
--
-- Resultado esperado (Parte B): apenas Dra. Ana (2 > 1.25)
-- ┌──────────────────────┬────────────────┬───────────────┬─────────────────┐
-- │ medico               │ crm            │ especialidade │ total_consultas │
-- ├──────────────────────┼────────────────┼───────────────┼─────────────────┤
-- │ Dra. Ana Clara Souza │ CRM-SP 123456  │ Cardiologia   │ 2               │
-- └──────────────────────┴────────────────┴───────────────┴─────────────────┘
