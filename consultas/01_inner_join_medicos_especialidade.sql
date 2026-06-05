-- ============================================================
-- Consulta 1 — INNER JOIN
-- Objetivo: Consultar médicos por especialidade
-- ============================================================

SELECT
    m.id            AS id_medico,
    m.nome          AS medico,
    m.crm,
    em.nome         AS especialidade
FROM medico m
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
ORDER BY
    em.nome,
    m.nome;
