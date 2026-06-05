-- ============================================================
-- Sistema de Agendamento de Consultas — Clínica Médica
-- DDL (Data Definition Language) — PostgreSQL
-- ============================================================

-- Remove tabelas caso já existam (ordem inversa por dependência)
DROP TABLE IF EXISTS consulta            CASCADE;
DROP TABLE IF EXISTS horario_atendimento CASCADE;
DROP TABLE IF EXISTS medico              CASCADE;
DROP TABLE IF EXISTS especialidade_medica CASCADE;
DROP TABLE IF EXISTS sala                CASCADE;
DROP TABLE IF EXISTS paciente            CASCADE;
DROP TABLE IF EXISTS parametro           CASCADE;

-- ============================================================
-- 1. Especialidade Médica
-- ============================================================
CREATE TABLE especialidade_medica (
    id   SERIAL       PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

-- ============================================================
-- 2. Médico
--    Relacionamento: Especialidade Médica (1) → Médico (N)
-- ============================================================
CREATE TABLE medico (
    id                      SERIAL       PRIMARY KEY,
    nome                    VARCHAR(150) NOT NULL,
    crm                     VARCHAR(20)  NOT NULL UNIQUE,
    id_especialidade_medica INTEGER      NOT NULL,

    CONSTRAINT fk_medico_especialidade
        FOREIGN KEY (id_especialidade_medica)
        REFERENCES especialidade_medica (id)
);

-- ============================================================
-- 3. Sala
-- ============================================================
CREATE TABLE sala (
    id     SERIAL      PRIMARY KEY,
    nome   VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'disponivel'
    -- Valores possíveis: 'disponivel', 'indisponivel'
);

-- ============================================================
-- 4. Paciente
-- ============================================================
CREATE TABLE paciente (
    id               SERIAL       PRIMARY KEY,
    nome             VARCHAR(150) NOT NULL,
    data_nascimento  DATE         NOT NULL,
    numero_paciente  VARCHAR(20)  NOT NULL UNIQUE
);

-- ============================================================
-- 5. Horário de Atendimento
-- ============================================================
CREATE TABLE horario_atendimento (
    id              SERIAL  PRIMARY KEY,
    id_medico       INTEGER NOT NULL,
    data_realizacao DATE    NOT NULL,
    horario_inicio  TIME    NOT NULL,
    horario_fim     TIME    NOT NULL,
    id_sala         INTEGER NOT NULL,

    CONSTRAINT fk_horario_medico
        FOREIGN KEY (id_medico)
        REFERENCES medico (id),

    CONSTRAINT fk_horario_sala
        FOREIGN KEY (id_sala)
        REFERENCES sala (id),

    -- Garante que o horário de início é anterior ao horário de fim
    CONSTRAINT chk_horario_valido
        CHECK (horario_inicio < horario_fim)
);

-- ============================================================
-- 6. Consulta (Entidade Associativa: Paciente ↔ Horário de Atendimento)
-- ============================================================
CREATE TABLE consulta (
    id                      SERIAL      PRIMARY KEY,
    id_paciente             INTEGER     NOT NULL,
    id_horario_atendimento  INTEGER     NOT NULL UNIQUE,
    status                  VARCHAR(20) NOT NULL DEFAULT 'agendada',

    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (id_paciente)
        REFERENCES paciente (id),

    CONSTRAINT fk_consulta_horario
        FOREIGN KEY (id_horario_atendimento)
        REFERENCES horario_atendimento (id),

    -- Garante status válido
    CONSTRAINT chk_status_consulta
        CHECK (status IN ('agendada', 'realizada'))
);


-- ============================================================
-- 7. Parâmetro
-- ============================================================
CREATE TABLE parametro (
    id        SERIAL       PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    descricao TEXT,
    valor     VARCHAR(255) NOT NULL
);

-- ============================================================
-- ÍNDICES AUXILIARES
-- ============================================================
CREATE INDEX idx_medico_especialidade ON medico (id_especialidade_medica);
CREATE INDEX idx_horario_medico       ON horario_atendimento (id_medico);
CREATE INDEX idx_horario_sala         ON horario_atendimento (id_sala);
CREATE INDEX idx_horario_data         ON horario_atendimento (data_realizacao);
CREATE INDEX idx_consulta_paciente    ON consulta (id_paciente);
CREATE INDEX idx_consulta_horario     ON consulta (id_horario_atendimento);
