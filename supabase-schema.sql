-- Script SQL pour créer les tables du LMS

-- Table des utilisateurs
CREATE TABLE users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  role TEXT CHECK (role IN ('admin', 'formateur', 'apprenant')) DEFAULT 'apprenant',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  last_login TIMESTAMP WITH TIME ZONE,
  avatar_url TEXT
);

-- Table des cours
CREATE TABLE courses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  content JSONB,
  created_by UUID REFERENCES users(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_published BOOLEAN DEFAULT false,
  level TEXT CHECK (level IN ('beginner', 'intermediate', 'expert')) DEFAULT 'intermediate',
  duration_minutes INTEGER DEFAULT 0,
  thumbnail_url TEXT
);

-- Table de progression des cours
CREATE TABLE course_progress (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  course_id UUID REFERENCES courses(id) ON DELETE CASCADE,
  started_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  last_activity TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  total_time_seconds INTEGER DEFAULT 0,
  chapters_completed TEXT[] DEFAULT '{}',
  is_active BOOLEAN DEFAULT false,
  current_chapter INTEGER DEFAULT 0,
  progress_percentage INTEGER DEFAULT 0,
  UNIQUE(user_id, course_id)
);

-- Table de cache IA
CREATE TABLE ai_cache (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  content_hash TEXT NOT NULL,
  transformation_type TEXT NOT NULL,
  level TEXT,
  result TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  user_id UUID REFERENCES users(id) ON DELETE SET NULL
);

-- Index pour améliorer les performances
CREATE INDEX idx_course_progress_user_id ON course_progress(user_id);
CREATE INDEX idx_course_progress_course_id ON course_progress(course_id);
CREATE INDEX idx_ai_cache_content_hash ON ai_cache(content_hash);
CREATE INDEX idx_ai_cache_transformation_type ON ai_cache(transformation_type);

-- RLS (Row Level Security) - Sécurité au niveau des lignes
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE course_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_cache ENABLE ROW LEVEL SECURITY;

-- Politiques RLS pour les utilisateurs
CREATE POLICY "Users can view their own data" ON users
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update their own data" ON users
  FOR UPDATE USING (auth.uid() = id);

-- Politiques RLS pour les cours
CREATE POLICY "Everyone can view published courses" ON courses
  FOR SELECT USING (is_published = true);

CREATE POLICY "Admins and formateurs can view all courses" ON courses
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'formateur')
    )
  );

CREATE POLICY "Admins and formateurs can create courses" ON courses
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'formateur')
    )
  );

-- Politiques RLS pour la progression des cours
CREATE POLICY "Users can view their own progress" ON course_progress
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update their own progress" ON course_progress
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Admins and formateurs can view all progress" ON course_progress
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE users.id = auth.uid() 
      AND users.role IN ('admin', 'formateur')
    )
  );

-- Politiques RLS pour le cache IA
CREATE POLICY "Everyone can view ai_cache" ON ai_cache
  FOR SELECT USING (true);

CREATE POLICY "Authenticated users can insert ai_cache" ON ai_cache
  FOR INSERT WITH CHECK (auth.uid() IS NOT NULL);

-- Fonction pour mettre à jour updated_at automatiquement
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Trigger pour courses
CREATE TRIGGER update_courses_updated_at 
  BEFORE UPDATE ON courses 
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insérer des utilisateurs de démo
INSERT INTO users (email, name, role) VALUES
  ('admin@lms.com', 'Administrateur', 'admin'),
  ('formateur@lms.com', 'Jean Formateur', 'formateur'),
  ('apprenant@lms.com', 'Marie Apprenante', 'apprenant');

-- Insérer un cours de démo
INSERT INTO courses (title, description, content, created_by, is_published, level, duration_minutes) VALUES
  (
    'Fondamentaux de la négociation commerciale',
    'Apprenez les techniques essentielles de négociation commerciale',
    '{"chapters": [{"title": "Introduction", "content": "Une négociation réussie repose sur quatre éléments essentiels..."}]}',
    (SELECT id FROM users WHERE email = 'formateur@lms.com'),
    true,
    'intermediate',
    120
  );
