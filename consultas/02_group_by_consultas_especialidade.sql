-- ============================================================
-- Consulta 2 — GROUP BY com função agregada
-- Objetivo: Quantidade de consultas por especialidade
-- ============================================================

SELECT
    em.nome             AS especialidade,
    COUNT(c.id)         AS total_consultas
FROM consulta c
INNER JOIN horario_atendimento ha
    ON c.id_horario_atendimento = ha.id
INNER JOIN medico m
    ON ha.id_medico = m.id
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
GROUP BY
    em.nome
ORDER BY
    total_consultas DESC;
