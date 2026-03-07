-- Création de la table des tâches
CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Données de test
INSERT INTO tasks (title, description, status) VALUES
    ('Apprendre Docker', 'Comprendre les conteneurs et Docker Compose', 'completed'),
    ('Déployer l application', 'Déployer l application multi-tiers avec Docker Compose', 'in-progress'),
    ('Rédiger la documentation', 'Écrire le README complet avec captures d écran', 'pending'),
    ('Tester les endpoints', 'Valider tous les endpoints de l API REST', 'pending'),
    ('Configurer les réseaux', 'Implémenter l isolation réseau frontend/backend/database', 'completed');
