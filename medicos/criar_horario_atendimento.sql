-- ============================================================
-- Operação do Médico: Criar Horário de Atendimento
-- ============================================================

INSERT INTO horario_atendimento (id_medico, data_realizacao, horario_inicio, horario_fim, id_sala)
VALUES (:id_medico, :data_realizacao, :horario_inicio, :horario_fim, :id_sala);
