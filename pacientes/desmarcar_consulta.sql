-- ============================================================
-- Operação do Paciente: Desmarcar Consulta
-- ============================================================

DELETE FROM consulta
WHERE
    id = :id_consulta
    AND id_paciente = :id_paciente;
