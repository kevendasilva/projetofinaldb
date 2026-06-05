-- ============================================================
-- Operação do Médico: Desmarcar Consulta
-- ============================================================

DELETE FROM consulta
WHERE
    id = :id_consulta
    AND id_horario_atendimento IN (
        SELECT ha.id
        FROM horario_atendimento ha
        WHERE ha.id_medico = :id_medico
    );
