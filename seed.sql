USE skillsnest;

INSERT INTO categorie (nom, description) VALUES
('Développement Web', 'HTML, CSS, JavaScript, PHP et frameworks modernes'),
('Data & IA', 'Analyse de données, Machine Learning et Python'),
('Bases de Données', 'Conception MERISE/UML, SQL, MySQL et NoSQL'),
('Design UI/UX', 'Maquettage Figma, prototypage et ergonomie'),
('DevOps & Cloud', 'Docker, CI/CD, Linux et déploiement'),
('Cybersécurité', 'Sécurité web, réseaux et bonnes pratiques');

-- INSERTION DES 25 COURS
INSERT INTO courses (
    titre, description, formateur, niveau, langue, duree, prix, note, nombre_inscrit, statut, date_publication, categorie_id
) VALUES
-- Catégorie 1 : Développement Web (5 cours)
('HTML5 & CSS3 : Les Bases', 'Apprenez à structurer et styliser vos premières pages web.', 'Achraf Bennani', 'debutant', 'fr', 12, 0.00, 4.8, 320, 'publie', '2026-01-15', 1),
('JavaScript ES6+ Moderne', 'Maîtrisez le DOM, les promesses, async/await et fetch.', 'Salma El Idrissi', 'intermediaire', 'fr', 20, 299.00, 4.7, 210, 'publie', '2026-02-10', 1),
('Tailwind CSS en Pratique', 'Créez des interfaces responsives rapidement avec Tailwind.', 'Youssef Tazi', 'debutant', 'ar', 10, 149.00, 4.5, 185, 'publie', '2026-03-05', 1),
('Architecture PHP & MVC', 'Construisez des applications backend propres en PHP orienté objet.', 'Achraf Bennani', 'avance', 'fr', 28, 450.00, 4.9, 140, 'publie', '2026-04-20', 1),
('React.js pour Débutants', 'Composants, hooks et gestion d''état avec React.', 'Nadia Mansouri', 'intermediaire', 'en', 24, 399.00, 4.6, 260, 'publie', '2026-05-12', 1),

-- Catégorie 2 : Data & IA (5 cours)
('Introduction à Python', 'Les fondamentaux de Python pour la programmation et la data.', 'Karim Chraibi', 'debutant', 'fr', 15, 0.00, 4.9, 450, 'publie', '2026-01-25', 2),
('Analyse de Données avec Pandas', 'Nettoyage, transformation et exploration de datasets.', 'Karim Chraibi', 'intermediaire', 'en', 18, 350.00, 4.7, 195, 'publie', '2026-03-18', 2),
('Machine Learning avec Scikit-Learn', 'Modèles supervisés, régression, classification et évaluation.', 'Hind Berrada', 'avance', 'en', 30, 599.00, 4.8, 175, 'publie', '2026-06-08', 2),
('Data Warehousing & ETL', 'Conception d''entrepôts de données et pipelines ETL.', 'Hind Berrada', 'avance', 'fr', 25, 499.00, 4.6, 110, 'publie', '2026-07-14', 2),
('Mathématiques pour l''IA', 'Algèbre linéaire, probabilités et statistiques appliquées.', 'Omar Fassi', 'intermediaire', 'ar', 16, 0.00, 4.4, 290, 'publie', '2026-08-02', 2),

-- Catégorie 3 : Bases de Données (4 cours)
('SQL Fondamental avec MySQL', 'Requêtes SELECT, jointures, agrégations et sous-requêtes.', 'Achraf Bennani', 'debutant', 'fr', 14, 199.00, 4.8, 310, 'publie', '2026-02-22', 3),
('Modélisation ERD & MCD', 'Concevez des schémas relationnels normalisés.', 'Salma El Idrissi', 'debutant', 'ar', 12, 150.00, 4.5, 160, 'publie', '2026-04-04', 3),
('Optimisation et Indexation SQL', 'Plans d''exécution, index et performances sur gros volumes.', 'Omar Fassi', 'avance', 'en', 22, 420.00, 4.9, 95, 'publie', '2026-09-10', 3),
('Introduction à MongoDB', 'Bases de données NoSQL orientées documents.', 'Karim Chraibi', 'intermediaire', 'fr', 16, 280.00, 4.6, 130, 'publie', '2026-10-01', 3),

-- Catégorie 4 : Design UI/UX (4 cours)
('Figma : Créer sa Première Maquette', 'Wireframing, auto-layout et export d''assets.', 'Leila Amrani', 'debutant', 'fr', 10, 0.00, 4.7, 380, 'publie', '2026-02-14', 4),
('Design System & Composants', 'Construisez une bibliothèque de composants réutilisables.', 'Leila Amrani', 'intermediaire', 'en', 18, 320.00, 4.8, 145, 'publie', '2026-05-28', 4),
('UX Research & Tests Utilisateurs', 'Interviews, personas et amélioration de l''expérience.', 'Nadia Mansouri', 'avance', 'fr', 20, 410.00, 4.5, 88, 'publie', '2026-08-19', 4),
('Responsive Design Mobile-First', 'Adaptez vos interfaces aux mobiles, tablettes et desktops.', 'Youssef Tazi', 'debutant', 'ar', 11, 180.00, 4.6, 205, 'publie', '2026-11-05', 4),

-- Catégorie 5 : DevOps & Cloud (4 cours)
('Git & GitHub : Workflow Pro', 'Branches, Pull Requests, Git Flow et résolution de conflits.', 'Youssef Tazi', 'debutant', 'fr', 8, 0.00, 4.9, 510, 'publie', '2026-03-29', 5),
('Docker & Docker Compose', 'Conteneurisez vos applications et bases de données.', 'Omar Fassi', 'intermediaire', 'en', 19, 380.00, 4.8, 225, 'publie', '2026-07-25', 5),
('Déploiement CI/CD avec GitHub Actions', 'Automatisez vos tests et déploiements en production.', 'Salma El Idrissi', 'avance', 'en', 21, 460.00, 4.7, 115, 'publie', '2026-12-01', 5),
('Administration Linux pour Devs', 'Ligne de commande, permissions, services et scripts Bash.', 'Omar Fassi', 'intermediaire', 'fr', 17, 290.00, 4.3, 0, 'brouillon', NULL, 5),

-- Catégorie 6 : Cybersécurité (3 cours)
('Sécurité des Applications Web (OWASP)', 'Prévention des failles XSS, CSRF et injections SQL.', 'Hind Berrada', 'intermediaire', 'fr', 22, 390.00, 4.6, 0, 'brouillon', NULL, 6),
('Introduction aux Réseaux & TCP/IP', 'Comprendre les protocoles, DNS, HTTP et pare-feux.', 'Nadia Mansouri', 'debutant', 'ar', 14, 220.00, 4.4, 0, 'brouillon', NULL, 6),
('Pentesting et Audit de Sécurité', 'Méthodologies d''audit et tests d''intrusion éthiques.', 'Leila Amrani', 'avance', 'en', 32, 650.00, 4.8, 0, 'brouillon', NULL, 6);