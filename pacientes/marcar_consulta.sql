-- ============================================================
-- Operação do Paciente: Marcar Consulta
-- ============================================================

INSERT INTO consulta (id_paciente, id_horario_atendimento, status)
VALUES (:id_paciente, :id_horario_atendimento, 'agendada');
