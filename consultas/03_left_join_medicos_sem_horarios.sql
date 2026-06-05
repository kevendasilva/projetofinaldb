-- ============================================================
-- Consulta 3 — LEFT JOIN
-- Objetivo: Listar todos os médicos, mesmo sem horários cadastrados
-- ============================================================

SELECT
    m.nome              AS medico,
    m.crm,
    em.nome             AS especialidade,
    COUNT(ha.id)        AS total_horarios
FROM medico m
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
LEFT JOIN horario_atendimento ha
    ON ha.id_medico = m.id
GROUP BY
    m.id,
    m.nome,
    m.crm,
    em.nome
ORDER BY
    total_horarios DESC,
    m.nome;
