-- ============================================
-- Script d'initialisation PolitTracker SaaS
-- ============================================

-- Extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Types ENUM
CREATE TYPE user_role AS ENUM ('super_admin', 'municipality_admin', 'contributor', 'citizen');
CREATE TYPE measure_status AS ENUM ('not_started', 'in_progress', 'completed', 'cancelled', 'delayed');
CREATE TYPE update_type AS ENUM ('progress', 'budget', 'milestone', 'comment');

-- ============================================
-- TABLE: municipalities
-- ============================================
CREATE TABLE municipalities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    logo_url TEXT,
    primary_color VARCHAR(7) DEFAULT '#0066CC',
    secondary_color VARCHAR(7) DEFAULT '#333333',
    contact_email VARCHAR(255),
    subscription_plan VARCHAR(50) DEFAULT 'basic',
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_municipalities_slug ON municipalities(slug);

-- ============================================
-- TABLE: users
-- ============================================
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    municipality_id UUID REFERENCES municipalities(id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role user_role NOT NULL,
    department VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
    UNIQUE(municipality_id, email)
);

CREATE INDEX idx_users_municipality ON users(municipality_id);
CREATE INDEX idx_users_email ON users(email);

-- ============================================
-- TABLE: themes
-- ============================================
CREATE TABLE themes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    municipality_id UUID REFERENCES municipalities(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    icon VARCHAR(50),
    color VARCHAR(7) DEFAULT '#666666',
    display_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_themes_municipality ON themes(municipality_id);

-- ============================================
-- TABLE: measures
-- ============================================
CREATE TABLE measures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    municipality_id UUID REFERENCES municipalities(id) ON DELETE CASCADE,
    theme_id UUID REFERENCES themes(id) ON DELETE SET NULL,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    status measure_status DEFAULT 'not_started',
    progress_percentage INT DEFAULT 0 CHECK (progress_percentage BETWEEN 0 AND 100),
    
    estimated_budget DECIMAL(15,2),
    actual_budget DECIMAL(15,2),
    currency VARCHAR(3) DEFAULT 'EUR',
    
    responsible_department VARCHAR(255),
    responsible_user_id UUID REFERENCES users(id) ON DELETE SET NULL,
    
    start_date DATE,
    expected_end_date DATE,
    actual_end_date DATE,
    
    is_priority BOOLEAN DEFAULT false,
    is_visible_public BOOLEAN DEFAULT true,
    source_document_url TEXT,
    
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_measures_municipality ON measures(municipality_id);
CREATE INDEX idx_measures_theme ON measures(theme_id);
CREATE INDEX idx_measures_status ON measures(status);

-- ============================================
-- TABLE: measure_updates (Audit Trail)
-- ============================================
CREATE TABLE measure_updates (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    measure_id UUID REFERENCES measures(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE SET NULL,
    update_type update_type NOT NULL,
    old_value TEXT,
    new_value TEXT,
    comment TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_updates_measure ON measure_updates(measure_id);
CREATE INDEX idx_updates_created ON measure_updates(created_at DESC);

-- ============================================
-- TRIGGERS
-- ============================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_municipalities_updated_at 
    BEFORE UPDATE ON municipalities
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_users_updated_at 
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_measures_updated_at 
    BEFORE UPDATE ON measures
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- DONNÉES DE DÉMONSTRATION
-- ============================================

-- Insérer une municipalité de démo
INSERT INTO municipalities (name, slug, primary_color, subscription_plan) 
VALUES ('Ville de Démo', 'ville-demo', '#0066CC', 'premium')
RETURNING id;

-- Message de confirmation
DO $$
BEGIN
    RAISE NOTICE '✅ Base de données initialisée avec succès';
    RAISE NOTICE '📊 1 municipalité de démo créée';
END $$;
