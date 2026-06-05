-- ============================================================
-- Consulta 4 — RIGHT JOIN
-- Objetivo: Listar todas as especialidades, mesmo sem médicos
-- ============================================================

SELECT
    em.nome         AS especialidade,
    m.nome          AS medico,
    m.crm
FROM medico m
RIGHT JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
ORDER BY
    em.nome,
    m.nome;
