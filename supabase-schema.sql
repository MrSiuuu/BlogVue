-- =====================================================
-- SCHEMA SUPABASE - Blog Issa Kouyate
-- =====================================================

-- Activation des extensions nécessaires
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- TABLES PRINCIPALES
-- =====================================================

-- Table des catégories
CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    color VARCHAR(7) DEFAULT '#3B82F6',
    icon VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des tags
CREATE TABLE tags (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(50) NOT NULL UNIQUE,
    slug VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des articles
CREATE TABLE articles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    excerpt TEXT,
    content TEXT,
    cover_url TEXT,
    video_url TEXT,
    category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
    status VARCHAR(20) DEFAULT 'draft' CHECK (status IN ('draft', 'published', 'archived')),
    type VARCHAR(20) DEFAULT 'article' CHECK (type IN ('article', 'tutorial')),
    
    -- Métadonnées SEO
    meta_title VARCHAR(255),
    meta_description TEXT,
    meta_keywords TEXT,
    
    -- Données spécifiques aux tutoriels
    intro TEXT,
    prerequisites TEXT[],
    steps JSONB,
    video_url_tutorial TEXT,
    checklist TEXT[],
    
    -- Données spécifiques aux articles longs
    faq JSONB,
    
    -- Métadonnées
    reading_time INTEGER DEFAULT 5,
    published_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Statistiques
    view_count INTEGER DEFAULT 0,
    like_count INTEGER DEFAULT 0
);

-- Table de liaison articles-tags
CREATE TABLE article_tags (
    article_id UUID REFERENCES articles(id) ON DELETE CASCADE,
    tag_id UUID REFERENCES tags(id) ON DELETE CASCADE,
    PRIMARY KEY (article_id, tag_id)
);

-- Table du glossaire
CREATE TABLE glossary_terms (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    term VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    definition TEXT NOT NULL,
    tags TEXT[],
    related_articles UUID[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des outils
CREATE TABLE tools (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL,
    short_desc TEXT NOT NULL,
    long_desc TEXT,
    category VARCHAR(100) NOT NULL,
    link_url TEXT NOT NULL,
    logo_url TEXT,
    is_affiliate BOOLEAN DEFAULT FALSE,
    affiliate_code VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table des partenaires
CREATE TABLE partners (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    type VARCHAR(50) NOT NULL,
    location VARCHAR(100),
    link_url TEXT,
    logo_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- FONCTIONS ET TRIGGERS
-- =====================================================

-- Fonction pour mettre à jour updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers pour updated_at
CREATE TRIGGER update_categories_updated_at BEFORE UPDATE ON categories
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_articles_updated_at BEFORE UPDATE ON articles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_glossary_terms_updated_at BEFORE UPDATE ON glossary_terms
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tools_updated_at BEFORE UPDATE ON tools
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_partners_updated_at BEFORE UPDATE ON partners
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Fonction pour générer le slug automatiquement
CREATE OR REPLACE FUNCTION generate_slug(input_text TEXT)
RETURNS TEXT AS $$
BEGIN
    RETURN lower(
        regexp_replace(
            regexp_replace(
                regexp_replace(input_text, '[^a-zA-Z0-9\s-]', '', 'g'),
                '\s+', '-', 'g'
            ),
            '-+', '-', 'g'
        )
    );
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- POLITIQUES RLS (Row Level Security)
-- =====================================================

-- Activation de RLS sur toutes les tables
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE article_tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE glossary_terms ENABLE ROW LEVEL SECURITY;
ALTER TABLE tools ENABLE ROW LEVEL SECURITY;
ALTER TABLE partners ENABLE ROW LEVEL SECURITY;

-- Politiques pour les catégories
CREATE POLICY "Categories are viewable by everyone" ON categories
    FOR SELECT USING (true);

CREATE POLICY "Categories are insertable by authenticated users" ON categories
    FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Categories are updatable by authenticated users" ON categories
    FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Categories are deletable by authenticated users" ON categories
    FOR DELETE USING (auth.role() = 'authenticated');

-- Politiques pour les tags
CREATE POLICY "Tags are viewable by everyone" ON tags
    FOR SELECT USING (true);

CREATE POLICY "Tags are insertable by authenticated users" ON tags
    FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Tags are updatable by authenticated users" ON tags
    FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Tags are deletable by authenticated users" ON tags
    FOR DELETE USING (auth.role() = 'authenticated');

-- Politiques pour les articles
CREATE POLICY "Published articles are viewable by everyone" ON articles
    FOR SELECT USING (status = 'published');

CREATE POLICY "All articles are viewable by authenticated users" ON articles
    FOR SELECT USING (auth.role() = 'authenticated');

CREATE POLICY "Articles are insertable by authenticated users" ON articles
    FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Articles are updatable by authenticated users" ON articles
    FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Articles are deletable by authenticated users" ON articles
    FOR DELETE USING (auth.role() = 'authenticated');

-- Politiques pour les autres tables
CREATE POLICY "Glossary terms are viewable by everyone" ON glossary_terms
    FOR SELECT USING (true);

CREATE POLICY "Tools are viewable by everyone" ON tools
    FOR SELECT USING (true);

CREATE POLICY "Partners are viewable by everyone" ON partners
    FOR SELECT USING (true);

-- Politiques d'insertion/mise à jour pour les tables publiques
CREATE POLICY "Glossary terms are manageable by authenticated users" ON glossary_terms
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Tools are manageable by authenticated users" ON tools
    FOR ALL USING (auth.role() = 'authenticated');

CREATE POLICY "Partners are manageable by authenticated users" ON partners
    FOR ALL USING (auth.role() = 'authenticated');

-- =====================================================
-- DONNÉES INITIALES
-- =====================================================

-- Insertion des catégories par défaut
INSERT INTO categories (name, slug, description, color, icon) VALUES
('Workflows n8n', 'workflows-n8n', 'Tutoriels et guides pour créer des workflows avec n8n', '#10B981', 'workflow'),
('IA appliquée', 'ia-appliquee', 'Intégration et utilisation de l''intelligence artificielle', '#8B5CF6', 'ai'),
('Automatisation', 'automatisation', 'Processus et workflows d''automatisation', '#F59E0B', 'automation'),
('Intégrations', 'integrations', 'Connexions entre différents services et APIs', '#3B82F6', 'integration'),
('Outils', 'outils', 'Présentation et guides d''outils', '#EF4444', 'tools');

-- Insertion des tags par défaut
INSERT INTO tags (name, slug) VALUES
('n8n', 'n8n'),
('workflow', 'workflow'),
('débutant', 'debutant'),
('ChatGPT', 'chatgpt'),
('OpenAI', 'openai'),
('API', 'api'),
('IA', 'ia'),
('automatisation', 'automatisation'),
('Zapier', 'zapier'),
('Supabase', 'supabase');

-- =====================================================
-- INDEX POUR LES PERFORMANCES
-- =====================================================

-- Index sur les articles
CREATE INDEX idx_articles_status ON articles(status);
CREATE INDEX idx_articles_category ON articles(category_id);
CREATE INDEX idx_articles_published_at ON articles(published_at);
CREATE INDEX idx_articles_slug ON articles(slug);

-- Index sur le glossaire
CREATE INDEX idx_glossary_terms_term ON glossary_terms(term);
CREATE INDEX idx_glossary_terms_slug ON glossary_terms(slug);

-- Index sur les outils
CREATE INDEX idx_tools_category ON tools(category);
CREATE INDEX idx_tools_affiliate ON tools(is_affiliate);

-- Index sur les partenaires
CREATE INDEX idx_partners_type ON partners(type);

-- =====================================================
-- STORAGE BUCKETS
-- =====================================================

-- Création des buckets de stockage (à exécuter manuellement dans Supabase)
-- INSERT INTO storage.buckets (id, name, public) VALUES
-- ('covers', 'covers', true),
-- ('inline-images', 'inline-images', true),
-- ('tools', 'tools', true),
-- ('partners', 'partners', true);

-- Politiques de stockage pour les covers
-- CREATE POLICY "Covers are publicly accessible" ON storage.objects
--     FOR SELECT USING (bucket_id = 'covers');

-- CREATE POLICY "Covers are uploadable by authenticated users" ON storage.objects
--     FOR INSERT WITH CHECK (bucket_id = 'covers' AND auth.role() = 'authenticated');

-- Politiques similaires pour les autres buckets...
