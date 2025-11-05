-- =============================================
-- PROJETO INTEGRADOR - MÓDULO 3: BANCO DE DADOS
-- Aplicação: PLAFORP
-- SGBD: PostgreSQL (ou padrão SQL similar)
-- =============================================

-- =============================================
-- 1. DDL (Data Definition Language) - CRIAÇÃO
-- =============================================

-- Limpa o banco (se as tabelas já existirem) para testes
DROP TABLE IF EXISTS praticas;
DROP TABLE IF EXISTS usuarios;

-- Tabela 1: usuarios
-- Armazena as informações dos professores que podem acessar o sistema.
CREATE TABLE usuarios (
    usuario_id SERIAL PRIMARY KEY, 
    nome_completo VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL, 
    data_criacao TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP 
);

-- Tabela 2: praticas
-- Armazena as "boas práticas" pedagógicas submetidas pelos professores.
CREATE TABLE praticas (
    pratica_id SERIAL PRIMARY KEY, 
    titulo VARCHAR(255) NOT NULL,
    descricao TEXT NOT NULL,
    componente_curricular VARCHAR(100),
    ano_serie VARCHAR(50),
    status VARCHAR(50) DEFAULT 'pendente', -- 'pendente' ou 'aprovado'
    data_submissao TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Chave Estrangeira (Relacionamento 1:N)
    autor_id INT NOT NULL, 
    
    CONSTRAINT fk_autor
        FOREIGN KEY(autor_id) 
        REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE -- Se o usuário for deletado, suas práticas também são.
);

-- =============================================
-- 2. DML (Data Manipulation Language) - CRUD
-- =============================================

-- ----- 2.1. CREATE (Inserção) -----
INSERT INTO usuarios (nome_completo, email, senha_hash)
VALUES
('Ana Silva', 'ana.silva@escola.br', 'hash_simulado_123'),
('Bruno Martins', 'bruno.martins@escola.br', 'hash_simulado_456');

INSERT INTO praticas (titulo, descricao, componente_curricular, ano_serie, autor_id, status)
VALUES
(
    'Gamificação na Matemática', 
    'Uso de quizzes interativos (Kahoot) para revisar tabuada.',
    'Matemática',
    '6º Ano',
    1, -- ID de Ana Silva
    'aprovado'
),
(
    'Debate Regrado em História', 
    'Atividade de debate sobre a Revolução Francesa.',
    'História',
    '8º Ano',
    2, -- ID de Bruno Martins
    'aprovado'
),
(
    'Criação de Mapas Mentais (Português)', 
    'Técnica para organizar ideias principais de um texto literário.',
    'Português',
    '7º Ano',
    1, -- ID de Ana Silva
    'pendente' -- Esta prática está pendente de aprovação
);

-- ----- 2.2. READ (Consultas) -----

-- Consulta 1: Selecionar todas as práticas APROVADAS
SELECT * FROM praticas WHERE status = 'aprovado';

-- Consulta 2: Selecionar todas as práticas de uma usuária específica (Ana Silva, ID 1)
-- Usamos JOIN para "juntar" as tabelas e mostrar o nome do autor
SELECT 
    p.titulo, 
    p.componente_curricular, 
    u.nome_completo AS autor
FROM 
    praticas p
JOIN 
    usuarios u ON p.autor_id = u.usuario_id
WHERE 
    p.autor_id = 1;

-- ----- 2.3. UPDATE (Atualização) -----
-- Aprovando a prática "Mapas Mentais" (ID 3) que estava pendente

UPDATE praticas
SET status = 'aprovado'
WHERE pratica_id = 3;

-- (Se você rodar a "Consulta 1" novamente, esta prática agora aparecerá)


-- ----- 2.4. DELETE (Remoção) -----
-- Removendo a prática "Debate Regrado" (ID 2)

DELETE FROM praticas
WHERE pratica_id = 2;

-- (Se você rodar a "Consulta 1" novamente, esta prática terá sumido)