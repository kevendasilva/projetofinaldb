-- ============================================================
-- Operação do Paciente: Consultar Horários Disponíveis
-- ============================================================

SELECT
    ha.id               AS id_horario,
    m.nome              AS medico,
    em.nome             AS especialidade,
    ha.data_realizacao,
    ha.horario_inicio,
    ha.horario_fim,
    s.nome              AS sala
FROM horario_atendimento ha
INNER JOIN medico m
    ON ha.id_medico = m.id
INNER JOIN especialidade_medica em
    ON m.id_especialidade_medica = em.id
INNER JOIN sala s
    ON ha.id_sala = s.id
WHERE
    s.status = 'disponivel'
    AND ha.data_realizacao >= CURRENT_DATE
    AND NOT EXISTS (
        SELECT 1
        FROM consulta c
        WHERE c.id_horario_atendimento = ha.id
    )
ORDER BY
    ha.data_realizacao,
    ha.horario_inicio;
