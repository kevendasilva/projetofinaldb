-- ============================================================
-- DADOS DE EXEMPLO (SEED)
-- ============================================================

-- Especialidades Médicas
INSERT INTO especialidade_medica (nome) VALUES
    ('Cardiologia'),
    ('Dermatologia'),
    ('Ortopedia'),
    ('Pediatria'),
    ('Neurologia');

-- Médicos
INSERT INTO medico (nome, crm, id_especialidade_medica) VALUES
    ('Dra. Ana Clara Souza',    'CRM-SP 123456', 1),  -- Cardiologia
    ('Dr. Carlos Eduardo Lima', 'CRM-SP 234567', 1),  -- Cardiologia
    ('Dra. Beatriz Ferreira',   'CRM-SP 345678', 2),  -- Dermatologia
    ('Dr. Daniel Oliveira',     'CRM-SP 456789', 3),  -- Ortopedia
    ('Dra. Elisa Martins',      'CRM-SP 567890', 4);  -- Pediatria

-- Salas
INSERT INTO sala (nome, status) VALUES
    ('Sala 101', 'disponivel'),
    ('Sala 102', 'disponivel'),
    ('Sala 103', 'indisponivel'),
    ('Sala 201', 'disponivel');

-- Pacientes
INSERT INTO paciente (nome, data_nascimento, numero_paciente) VALUES
    ('João Silva',         '1990-03-15', 'PAC-001'),
    ('Maria Santos',       '1985-07-22', 'PAC-002'),
    ('Pedro Almeida',      '2000-11-08', 'PAC-003'),
    ('Fernanda Costa',     '1978-01-30', 'PAC-004'),
    ('Lucas Nascimento',   '1995-09-12', 'PAC-005');

-- Horários de Atendimento
INSERT INTO horario_atendimento (id_medico, data_realizacao, horario_inicio, horario_fim, id_sala) VALUES
    (1, '2026-06-10', '08:00', '08:30', 1),  -- Dra. Ana, Sala 101
    (1, '2026-06-10', '08:30', '09:00', 1),  -- Dra. Ana, Sala 101
    (1, '2026-06-10', '09:00', '09:30', 1),  -- Dra. Ana, Sala 101
    (2, '2026-06-10', '10:00', '10:30', 2),  -- Dr. Carlos, Sala 102
    (2, '2026-06-10', '10:30', '11:00', 2),  -- Dr. Carlos, Sala 102
    (3, '2026-06-11', '14:00', '14:30', 1),  -- Dra. Beatriz, Sala 101
    (3, '2026-06-11', '14:30', '15:00', 1),  -- Dra. Beatriz, Sala 101
    (4, '2026-06-12', '09:00', '09:30', 4),  -- Dr. Daniel, Sala 201
    (4, '2026-06-12', '09:30', '10:00', 4),  -- Dr. Daniel, Sala 201
    (5, '2026-06-13', '08:00', '08:30', 2);  -- Dra. Elisa, Sala 102

-- Consultas (Agendamentos)
INSERT INTO consulta (id_paciente, id_horario_atendimento, status) VALUES
    (1, 1, 'agendada'),    -- João → Dra. Ana, 10/06 08:00
    (2, 2, 'agendada'),    -- Maria → Dra. Ana, 10/06 08:30
    (3, 4, 'agendada'),    -- Pedro → Dr. Carlos, 10/06 10:00
    (4, 6, 'agendada'),    -- Fernanda → Dra. Beatriz, 11/06 14:00
    (1, 8, 'agendada'),    -- João → Dr. Daniel, 12/06 09:00
    (2, 7, 'realizada');   -- Maria → Dra. Beatriz, 11/06 14:30 (realizada)

-- Parâmetros do Sistema
INSERT INTO parametro (nome, descricao, valor) VALUES
    ('horario_limite_inicio', 'Horário mínimo para início de atendimento', '07:00'),
    ('horario_limite_fim',    'Horário máximo para fim de atendimento',    '20:00'),
    ('duracao_padrao',        'Duração padrão de uma consulta em minutos', '30');
