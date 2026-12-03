-- Banco de dados da escala mensal (SQLite)
-- Gerado a partir da imagem 'DEZEMBRO_2026_page-0001.jpg' e do modelo json.txt
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS filiais (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nome TEXT NOT NULL UNIQUE,
  necessario_abertura INTEGER NOT NULL DEFAULT 2,
  necessario_fechamento INTEGER NOT NULL DEFAULT 2,
  max_dias_semana INTEGER NOT NULL DEFAULT 5
);

CREATE TABLE IF NOT EXISTS turnos_tipo (
  codigo TEXT PRIMARY KEY,
  descricao TEXT NOT NULL,
  horario TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS pessoas (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  filial_id INTEGER NOT NULL REFERENCES filiais(id) ON DELETE CASCADE,
  nome TEXT NOT NULL,
  UNIQUE(filial_id, nome)
);

CREATE TABLE IF NOT EXISTS escala_dias (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  pessoa_id INTEGER NOT NULL REFERENCES pessoas(id) ON DELETE CASCADE,
  ano_mes TEXT NOT NULL,            -- formato AAAA-MM
  dia INTEGER NOT NULL,             -- 1..31
  codigo TEXT REFERENCES turnos_tipo(codigo), -- ABR, INT, INT2, INT3, FEC, FOL ou NULL
  UNIQUE(pessoa_id, ano_mes, dia)
);

CREATE INDEX IF NOT EXISTS idx_escala_mes ON escala_dias(ano_mes);
CREATE INDEX IF NOT EXISTS idx_escala_pessoa ON escala_dias(pessoa_id);

-- Filial extraída da imagem (sem nome definido no documento original)
INSERT OR IGNORE INTO filiais (id, nome, necessario_abertura, necessario_fechamento, max_dias_semana)
VALUES (1, 'Filial 1', 2, 2, 5);

INSERT OR IGNORE INTO turnos_tipo (codigo, descricao, horario) VALUES
  ('ABR', 'Abertura', '09:00–17:00'),
  ('INT', 'Intermediário', '11:00–19:00'),
  ('INT2', 'Intermediário 2', '12:00–20:00'),
  ('INT3', 'Intermediário 3', '13:00–21:00'),
  ('FEC', 'Fechamento', '14:00–22:00'),
  ('FOL', 'Folga', '—');

INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (1, 1, 'Barbara');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (2, 1, 'Fabiana');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (3, 1, 'Tatiane');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (4, 1, 'Evelim');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (5, 1, 'Iasmim');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (6, 1, 'Sandra');
INSERT OR IGNORE INTO pessoas (id, filial_id, nome) VALUES (7, 1, 'SUPORTE');

-- Dados de Dezembro/2026 extraídos da imagem
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 1, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 2, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 3, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 4, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 5, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 7, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 8, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 9, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 10, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 11, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 12, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 13, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 14, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 15, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 16, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 17, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 18, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 19, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 21, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 22, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 23, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 24, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 26, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 27, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 28, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 29, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 30, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (1, '2026-12', 31, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 1, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 2, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 3, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 4, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 5, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 6, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 7, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 9, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 10, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 11, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 12, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 13, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 14, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 15, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 16, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 17, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 18, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 19, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 20, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 21, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 22, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 23, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 24, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 26, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 27, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 28, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 29, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 30, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (2, '2026-12', 31, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 1, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 2, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 3, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 4, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 5, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 7, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 9, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 10, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 11, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 12, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 13, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 14, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 15, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 16, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 17, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 18, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 19, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 21, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 22, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 23, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 24, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 26, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 27, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 28, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 29, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 30, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (3, '2026-12', 31, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 1, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 2, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 3, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 4, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 5, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 7, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 9, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 10, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 11, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 12, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 13, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 14, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 15, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 16, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 17, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 18, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 19, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 21, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 22, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 23, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 24, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 26, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 27, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 28, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 29, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 30, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (4, '2026-12', 31, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 1, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 2, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 3, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 4, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 5, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 7, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 9, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 10, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 11, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 12, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 13, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 14, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 15, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 16, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 17, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 18, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 19, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 21, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 22, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 23, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 24, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 26, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 27, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 28, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 29, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 30, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (5, '2026-12', 31, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 1, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 2, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 3, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 4, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 5, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 7, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 8, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 9, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 10, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 11, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 12, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 13, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 14, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 15, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 16, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 17, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 18, 'INT3');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 19, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 21, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 22, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 23, 'INT2');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 24, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 26, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 27, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 28, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 29, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 30, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (6, '2026-12', 31, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 1, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 2, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 3, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 4, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 5, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 6, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 7, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 9, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 10, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 11, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 12, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 13, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 14, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 15, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 16, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 17, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 18, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 19, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 20, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 21, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 22, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 23, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 24, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 25, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 26, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 27, 'FOL');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 28, 'FEC');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 29, 'ABR');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 30, 'INT');
INSERT OR REPLACE INTO escala_dias (pessoa_id, ano_mes, dia, codigo) VALUES (7, '2026-12', 31, 'INT');
