USE skillnest;
SET NAMES utf8mb4;
INSERT INTO categories(nom,descriptions)
VALUE
("Developpement Web","Apprendre a creer des sites et applications web"),
("Data Science" , "Analyse des donnees et programmation"),
("Bureautique","Maitriser les outils bureautiques et analytiques"),
("Design", "Creation graphique et design des interfaces"),
("Marketing Digital", "Marketing en ligne et gestion des reseaux sociaux"),
("Langues","Apprentissage des langues etrangeres");




INSERT INTO courses (titre, descriptions, formateur, niveau, langue, duree, prix, notee, nbr_inscrits, etat, date_publ, categories_id)
VALUES
('CSS', 'Styliser les pages web', 'Achraf Chaoub', 'debutant', 'fr', 3, NULL, 4.5, 120, 'publie', '2026-10-05', 1),
('JavaScript', 'Apprendre les bases de JavaScript', 'Sara Amrani', 'intermediaire', 'fr', 10, 250.00, 4.8, 200, 'publie', '2026-09-12', 1),
('PHP', 'Developpement backend avec PHP', 'Youssef Alaoui', 'intermediaire', 'fr', 8, 300.00, 4.2, 85, 'publie', '2026-08-15', 1),
('MySQL', 'Apprendre les bases des bases de donnees', 'Mehdi Karim', 'debutant', 'ar', 6, NULL, 4.6, 150, 'publie', '2026-11-02', 2),
('Python', 'Introduction a la programmation Python', 'Salma Idrissi', 'debutant', 'en', 12, 350.00, 4.9, 300, 'publie', '2026-07-20', 2),
('SQL Avance', 'Maitriser les requetes SQL avancees', 'Mehdi Karim', 'avance', 'fr', 7, 280.00, 4.7, 90, 'publie', '2026-10-18', 2),
('Excel', 'Apprendre Microsoft Excel', 'Omar Naji', 'debutant', 'ar', 5, NULL, 4.3, 180, 'publie', '2026-09-25', 3),
('Power BI', 'Analyser les donnees avec Power BI', 'Salma Idrissi', 'intermediaire', 'en', 9, 400.00, 4.8, 110, 'publie', '2026-08-08', 3),
('Figma', 'Creer des interfaces avec Figma', 'Nadia Benali', 'debutant', 'fr', 6, 200.00, 4.5, 75, 'publie', '2026-11-15', 4),
('UI UX Design', 'Introduction au design UX UI', 'Nadia Benali', 'intermediaire', 'en', 8, 320.00, 4.7, 95, 'publie', '2026-10-22', 4),
('Photoshop', 'Maitriser Adobe Photoshop', 'Imane Rami', 'avance', 'fr', 11, 450.00, 4.9, 130, 'publie', '2026-07-10', 4),
('Marketing Digital', 'Les bases du marketing digital', 'Omar Naji', 'debutant', 'ar', 5, NULL, 4.4, 210, 'publie', '2026-09-05', 5),
('SEO', 'Optimiser le referencement naturel', 'Sara Amrani', 'intermediaire', 'fr', 7, 270.00, 4.6, 80, 'publie', '2026-08-19', 5),
('Social Media', 'Gerer les reseaux sociaux', 'Imane Rami', 'avance', 'en', 6, 350.00, 4.5, 65, 'publie', '2026-11-20', 5),
('Anglais', 'Apprendre les bases de la langue anglaise', 'Youssef Alaoui', 'debutant', 'ar', 15, NULL, 4.8, 250, 'publie', '2026-10-01', 6),
('Francais', 'Ameliorer son niveau en francais', 'Salma Idrissi', 'intermediaire', 'fr', 12, 220.00, 4.3, 100, 'publie', '2026-07-25', 6),
('Espagnol', 'Introduction a la langue espagnole', 'Nadia Benali', 'debutant', 'en', 10, NULL, 4.6, 140, 'publie', '2026-09-18', 6),
('React JS', 'Creer des applications avec React', 'Achraf Chaoub', 'avance', 'fr', 14, 500.00, 4.9, 160, 'brouillon', NULL, 1),
('Laravel', 'Developpement web avec Laravel', 'Mehdi Karim', 'avance', 'fr', 12, 400.00, 4.5, 0, 'brouillon', NULL, 1),
('Machine Learning', 'Introduction au Machine Learning', 'Salma Idrissi', 'avance', 'en', 18, 600.00, 0.0, 0, 'brouillon', NULL, 2),
('Illustrator', 'Apprendre Adobe Illustrator', 'Imane Rami', 'intermediaire', 'fr', 9, 320.00, 0.0, 0, 'brouillon', NULL, 4),
('Git et GitHub', 'Gerer les versions de vos projets', 'Achraf Chaoub', 'debutant', 'fr', 4, NULL, 4.7, 190, 'publie', '2026-11-25', 1),
('Data Analysis', 'Analyser les donnees avec Python', 'Omar Naji', 'avance', 'en', 16, 550.00, 4.8, 115, 'publie', '2026-08-28', 3),
('Communication', 'Developper ses competences en communication', 'Youssef Alaoui', 'intermediaire', 'ar', 5, 180.00, 4.2, 70, 'publie', '2026-10-12', 6);

-- Admin	08b1b23dbe60
-- apprenat  856cd6fd170a
INSERT INTO users (nom, email, password_hash, role)
VALUES
('Amin', 'admin@skillnest.com', '$2y$12$oWJNTVvfH3GnC.Icv2yTbugl8fs2lPX0A99PbvqOXuCtxF2IjvW6q', 'admin'),
('Ahmed', 'ahmed@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Sara', 'sara@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Youssef', 'youssef@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Salma', 'salma@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Omar', 'omar@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Imane', 'imane@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Mehdi', 'mehdi@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant'),
('Nadia', 'nadia@gmail.com', '$2y$12$fG/UOcNqZjs27snufBpZ9O/tl6wIcrIctsBcRNGqLu9zejejdStaK', 'apprenant');

INSERT INTO lessons (titre, duree_minutes, position, courses_id)
VALUES

('Introduction', 15, 1, 1),
('Les bases', 25, 2, 1),
('Exercices pratiques', 30, 3, 1),


('Introduction', 10, 1, 2),
('Concepts fondamentaux', 20, 2, 2),
('Projet pratique', 35, 3, 2),


('Découverte', 15, 1, 3),
('Apprentissage des bases', 30, 2, 3),
('Mise en pratique', 40, 3, 3),


('Introduction', 10, 1, 4),
('Les fondamentaux', 25, 2, 4),
('Application pratique', 35, 3, 4),

('Présentation', 15, 1, 5),
('Techniques avancées', 30, 2, 5),
('Exercice final', 45, 3, 5),


('Introduction', 10, 1, 6),
('Cours complet', 25, 2, 6),
('Projet final', 40, 3, 6);

-- insert into enrollement
INSERT INTO enrollements(users_id, courses_id, progression)
VALUES
(2, 1, 0),
(2, 2, 25),
(2, 3, 50),

(3, 1, 100),
(3, 2, 40),
(3, 4, 0),

(4, 1, 60),
(4, 3, 20),
(4, 5, 0),

(5, 2, 100),
(5, 4, 75),
(5, 6, 10),

(6, 1, 30),
(6, 5, 50),

(7, 2, 60),
(7, 3, 100),

(8, 4, 20),
(8, 6, 80),

(9, 5, 100),
(9, 6, 0);