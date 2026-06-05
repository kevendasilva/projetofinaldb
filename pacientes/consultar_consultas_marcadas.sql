-- ============================================================
-- Operação do Paciente: Consultar Consultas Marcadas
-- ============================================================

SELECT
    c.id                AS id_consulta,
    m.nome              AS medico,
    em.nome             AS especialidade,
    ha.data_realizacao,
    ha.horario_inicio,
    ha.horario_fim,
    s.nome              AS sala,
    c.status
FROM consulta c
INNER JOIN horario_atendimento ha
    ON c.id_horario_atendimento = ha.id
INNER JOIN medico m
    ON ha.id_medico = m.id
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
INNER JOIN sala s
    ON ha.id_sala = s.id
WHERE
    c.id_paciente = :id_paciente
ORDER BY
    ha.data_realizacao,
    ha.horario_inicio;
