-- Tabela para 'distribuicao_faixa_etaria_pathfinder.csv'
CREATE TABLE distribuicao_faixa_etaria (
    age_range VARCHAR(50) PRIMARY KEY,
    percentage SMALLINT NOT NULL CHECK (percentage >= 0 AND percentage <= 100)
);

--------------------------------------------------

-- Tabela para 'top_carreiras_pathfinder.csv'
CREATE TABLE top_carreiras (
    name TEXT PRIMARY KEY,
    value INTEGER NOT NULL CHECK (value >= 0)
);

--------------------------------------------------

-- Tabela para 'kpis_pathfinder.csv'
-- Nota: O campo 'value' está como TEXT porque contém tanto números quanto texto
CREATE TABLE kpis (
    metric VARCHAR(100) PRIMARY KEY,
    value TEXT NOT NULL
);

--------------------------------------------------

-- Tabela para 'atendimentos_mensais_pathfinder.csv'
CREATE TABLE atendimentos_mensais (
    month CHAR(3) PRIMARY KEY,
    users INTEGER NOT NULL CHECK (users >= 0)
);

--------------------------------------------------

-- Tabela para 'usuarios_por_estado_pathfinder.csv'
CREATE TABLE usuarios_por_estado (
    state CHAR(2) PRIMARY KEY,
    users INTEGER NOT NULL CHECK (users >= 0)
);

--------------------------------------------------

CREATE TABLE conversations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at TIMESTAMPTZ DEFAULT now(),
  user_phone TEXT NOT NULL,
  message TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('user', 'assistant')),
  conversation_id TEXT
);

-- Índice para buscar conversas por telefone mais rápido
CREATE INDEX idx_user_phone ON conversations(user_phone);
CREATE INDEX idx_conversation_id ON conversations(conversation_id);