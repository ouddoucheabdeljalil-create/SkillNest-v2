USE skillnest;
SET NAMES utf8mb4;
SELECT titre , formateur , prix FROM courses ;
-- +-------------------+----------------------+--------+
-- | titre             | formateur            | prix   |
-- +-------------------+----------------------+--------+
-- | CSS               | Achraf Chaoub        |   0.00 |
-- | JavaScript        | Sara Amrani          | 160.00 |
-- | MySQL             | Mehdi Karim          |   0.00 |
-- | Python            | Salma Idrissi        | 350.00 |
-- | SQL Avance        | Mehdi Karim          | 280.00 |
-- | Excel             | Omar Naji            |   0.00 |
-- | Power BI          | Salma Idrissi        | 400.00 |
-- | Figma             | Nadia Benali         | 200.00 |
-- | UI UX Design      | Nadia Benali         | 320.00 |
-- | Photoshop         | Imane Rami           | 450.00 |
-- | Marketing Digital | Omar Naji            |   0.00 |
-- | SEO               | Sara Amrani          | 270.00 |
-- | Social Media      | Imane Rami           | 350.00 |
-- | Anglais           | Youssef Alaoui       |   0.00 |
-- | Francais          | Salma Idrissi        | 220.00 |
-- | Espagnol          | Nadia Benali         |   0.00 |
-- | React JS          | Achraf Chaoub        | 500.00 |
-- | Laravel           | Mehdi Karim          | 400.00 |
-- | Machine Learning  | Salma Idrissi        | 600.00 |
-- | Illustrator       | Imane Rami           | 320.00 |
-- | Git et GitHub     | Achraf Chaoub        |   0.00 |
-- | Data Analysis     | Omar Naji            | 550.00 |
-- | Communication     | Youssef Alaoui       | 180.00 |
-- | Tamazight         | abdeljalil ouddouche |   0.00 |
-- +-------------------+----------------------+--------+

SELECT * FROM courses 
WHERE prix = 0 AND etat  = "publie" AND niveau   = "debutant" AND langue = "fr";

-- +----+---------------+-----------------------------------+---------------+----------+--------+-------+------+-------+--------------+--------+------------+---------------+
-- | id | titre         | descriptions                      | formateur     | niveau   | langue | duree | prix | notee | nbr_inscrits | etat   | date_publ  | categories_id |
-- +----+---------------+-----------------------------------+---------------+----------+--------+-------+------+-------+--------------+--------+------------+---------------+
-- |  1 | CSS           | Styliser les pages web            | Achraf Chaoub | debutant | fr     |     3 | 0.00 |   4.5 |          122 | publi� | 2026-10-05 |             1 |
-- | 22 | Git et GitHub | Gerer les versions de vos projets | Achraf Chaoub | debutant | fr     |     4 | 0.00 |   4.7 |          190 | publi� | 2026-11-25 |             1 |
-- +----+---------------+-----------------------------------+---------------+----------+--------+-------+------+-------+--------------+--------+------------+---------------+

SELECT * FROM courses 
WHERE prix BETWEEN 100 AND 200 AND titre LIKE "%JavaScript%" AND langue IN ("fr","ar");

-- +----+------------+-----------------------------------+-------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+
-- | id | titre      | descriptions                      | formateur   | niveau        | langue | duree | prix   | notee | nbr_inscrits | etat   | date_publ  | categories_id |
-- +----+------------+-----------------------------------+-------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+
-- |  2 | JavaScript | Apprendre les bases de JavaScript | Sara Amrani | intermediaire | fr     |    10 | 160.00 |   4.8 |          200 | publi� | 2026-09-12 |             1 |
-- +----+------------+-----------------------------------+-------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+

SELECT * FROM courses
ORDER BY date_publ;
-- +----+-------------------+---------------------------------------------+----------------------+---------------+--------+-------+--------+-------+--------------+-----------+------------+---------------+
-- | id | titre             | descriptions                                | formateur            | niveau        | langue | duree | prix   | notee | nbr_inscrits | etat      | date_publ  | categories_id |
-- +----+-------------------+---------------------------------------------+----------------------+---------------+--------+-------+--------+-------+--------------+-----------+------------+---------------+
-- | 21 | Illustrator       | Apprendre Adobe Illustrator                 | Imane Rami           | intermediaire | fr     |     9 | 320.00 |   0.0 |            0 | brouillon | NULL       |             4 |
-- |  7 | Excel             | Apprendre Microsoft Excel                   | Omar Naji            | debutant      | ar     |     5 |   0.00 |   4.3 |          180 | publi�    | 2026-09-25 |             3 |
-- | 15 | Anglais           | Apprendre les bases de la langue anglaise   | Youssef Alaoui       | debutant      | ar     |    15 |   0.00 |   4.8 |          250 | publi�    | 2026-10-01 |             6 |
-- |  1 | CSS               | Styliser les pages web                      | Achraf Chaoub        | debutant      | fr     |     3 |   0.00 |   4.5 |          122 | publi�    | 2026-10-05 |             1 |
-- | 24 | Communication     | Developper ses competences en communication | Youssef Alaoui       | intermediaire | ar     |     5 | 180.00 |   4.2 |           70 | publi�    | 2026-10-12 |             6 |
-- |  6 | SQL Avance        | Maitriser les requetes SQL avancees         | Mehdi Karim          | avance        | fr     |     7 | 280.00 |   4.7 |           90 | publi�    | 2026-10-18 |             2 |
-- | 10 | UI UX Design      | Introduction au design UX UI                | Nadia Benali         | intermediaire | en     |     8 | 320.00 |   4.7 |           95 | publi�    | 2026-10-22 |             4 |
-- |  4 | MySQL             | Apprendre les bases des bases de donnees    | Mehdi Karim          | debutant      | ar     |     6 |   0.00 |   4.6 |          150 | publi�    | 2026-11-02 |             2 |
-- |  9 | Figma             | Creer des interfaces avec Figma             | Nadia Benali         | debutant      | fr     |     6 | 200.00 |   4.5 |           75 | publi�    | 2026-11-15 |             4 |
-- | 14 | Social Media      | Gerer les reseaux sociaux                   | Imane Rami           | avance        | en     |     6 | 350.00 |   4.5 |           65 | publi�    | 2026-11-20 |             5 |
-- | 22 | Git et GitHub     | Gerer les versions de vos projets           | Achraf Chaoub        | debutant      | fr     |     4 |   0.00 |   4.7 |          190 | publi�    | 2026-11-25 |             1 |
-- | 18 | React JS          | Creer des applications avec React           | Achraf Chaoub        | avance        | fr     |    14 | 500.00 |   4.9 |          160 | publi�    | 2026-12-16 |             1 |
-- +----+-------------------+---------------------------------------------+----------------------+---------------+--------+-------+--------+-------+--------------+-----------+------------+---------------+

SELECT * FROM courses 
ORDER BY notee DESC
LIMIT 5;

-- +----+-----------+-------------------------------------------+----------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+
-- | id | titre     | descriptions                              | formateur      | niveau        | langue | duree | prix   | notee | nbr_inscrits | etat   | date_publ  | categories_id |
-- +----+-----------+-------------------------------------------+----------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+
-- | 11 | Photoshop | Maitriser Adobe Photoshop                 | Imane Rami     | avance        | fr     |    11 | 450.00 |   4.9 |          130 | publi� | 2026-07-10 |             4 |
-- | 18 | React JS  | Creer des applications avec React         | Achraf Chaoub  | avance        | fr     |    14 | 500.00 |   4.9 |          160 | publi� | 2026-12-16 |             1 |
-- |  5 | Python    | Introduction a la programmation Python    | Salma Idrissi  | debutant      | en     |    12 | 350.00 |   4.9 |          300 | publi� | 2026-07-20 |             2 |
-- |  8 | Power BI  | Analyser les donnees avec Power BI        | Salma Idrissi  | intermediaire | en     |     9 | 400.00 |   4.8 |          110 | publi� | 2026-08-08 |             3 |
-- | 15 | Anglais   | Apprendre les bases de la langue anglaise | Youssef Alaoui | debutant      | ar     |    15 |   0.00 |   4.8 |          250 | publi� | 2026-10-01 |             6 |
-- +----+-----------+-------------------------------------------+----------------+---------------+--------+-------+--------+-------+--------------+--------+------------+---------------+

SELECT DISTINCT formateur FROM courses;
-- +----------------------+
-- | formateur            |
-- +----------------------+
-- | Achraf Chaoub        |
-- | Sara Amrani          |
-- | Mehdi Karim          |
-- | Salma Idrissi        |
-- | Omar Naji            |
-- | Nadia Benali         |
-- | Imane Rami           |
-- | Youssef Alaoui       |
-- | abdeljalil ouddouche |
-- +----------------------+

SELECT * FROM courses
WHERE notee IS NULL;

-- ----------------------------------------------------------------------------( JOUR 5 )------------------------------------------------------------------------------------------------

SELECT COUNT(*) FROM courses
WHERE etat = "publie";

-- +----------+
-- | COUNT(*) |
-- +----------+
-- |       21 |
-- +----------+

SELECT AVG(prix) FROM courses;

-- +------------+
-- | AVG(prix)  |
-- +------------+
-- | 231.250000 |
-- +------------+

SELECT ROUND(AVG(prix),2) FROM courses;

-- +--------------------+
-- | ROUND(AVG(prix),2) |
-- +--------------------+
-- |             231.25 |
-- +--------------------+

SELECT MAX(prix) FROM courses;

-- +-----------+
-- | MAX(prix) |
-- +-----------+
-- |    600.00 |
-- +-----------+

SELECT MIN(prix) FROM courses;

-- +-----------+
-- | MIN(prix) |
-- +-----------+
-- |      0.00 |
-- +-----------+
SELECT SUM(nbr_inscrits) FROM courses;
-- +-------------------+
-- | SUM(nbr_inscrits) |
-- +-------------------+
-- |              2972 |
-- +-------------------+

SELECT SUM(prix * nbr_inscrits)  AS total_des_inscrits FROM courses;

-- +--------------------+
-- | total_des_inscrits |
-- +--------------------+
-- |          532300.00 |
-- +--------------------+

SELECT DISTINCT niveau, COU NT(titre) AS number_of_courses
FROM courses
GROUP BY niveau;

-- +---------------+-------------------+
-- | niveau        | number_of_courses |
-- +---------------+-------------------+
-- | debutant      |                10 |
-- | intermediaire |                 7 |
-- | avance        |                 7 |
-- +---------------+-------------------+

SELECT formateur, SUM(nbr_inscrits) AS number_inscrits
FROM courses
GROUP by formateur
ORDER by number_inscrits DESC;
-- +----------------------+-----------------+
-- | formateur            | number_inscrits |
-- +----------------------+-----------------+
-- | Salma Idrissi        |             510 |
-- | Omar Naji            |             505 |
-- | Achraf Chaoub        |             472 |
-- | Youssef Alaoui       |             320 |
-- | Nadia Benali         |             310 |
-- | Sara Amrani          |             280 |
-- | Mehdi Karim          |             240 |
-- | Imane Rami           |             195 |
-- | abdeljalil ouddouche |             140 |
-- +----------------------+-----------------+

SELECT formateur , COUNT(*)
FROM courses
GROUP BY formateur
HAVING COUNT(*) >= 3;
-- +---------------+----------+
-- | formateur     | COUNT(*) |
-- +---------------+----------+
-- | Achraf Chaoub |        3 |
-- | Mehdi Karim   |        3 |
-- | Salma Idrissi |        4 |
-- | Omar Naji     |        3 |
-- | Nadia Benali  |        3 |
-- | Imane Rami    |        3 |
-- +---------------+----------+

--------------------------------------------------------------------- V2 ------------------------------------------------------

SELECT courses.titre as courses, categories.nom as categories , lessons.titre as lessons
FROM courses
inner join categories
ON categories.id = courses.categories_id
inner join lessons
ON courses.id = lessons.courses_id
WHERE courses.etat = 'publie'
ORDER BY courses.titre ;
-- +------------+-------------------+-------------------------+
-- | courses    | categories        | lessons                 |
-- +------------+-------------------+-------------------------+
-- | CSS        | Developpement Web | Exercices pratiques     |
-- | CSS        | Developpement Web | Introduction            |
-- | CSS        | Developpement Web | Les bases               |
-- | JavaScript | Developpement Web | Concepts fondamentaux   |
-- | JavaScript | Developpement Web | Introduction            |
-- | JavaScript | Developpement Web | Projet pratique         |
-- | MySQL      | Data Science      | Application pratique    |
-- | MySQL      | Data Science      | Introduction            |
-- | MySQL      | Data Science      | Les fondamentaux        |
-- | PHP        | Developpement Web | Apprentissage des bases |
-- | PHP        | Developpement Web | Découverte              |
-- | PHP        | Developpement Web | Mise en pratique        |
-- | Python     | Data Science      | Exercice final          |
-- | Python     | Data Science      | Présentation            |
-- | Python     | Data Science      | Techniques avancées     |
-- | SQL Avance | Data Science      | Cours complet           |
-- | SQL Avance | Data Science      | Introduction            |
-- | SQL Avance | Data Science      | Projet final            |
-- +------------+-------------------+-------------------------+

SELECT courses.titre, COUNT(enrollements.id) AS nombre_inscrits
FROM courses
LEFT JOIN enrollements
ON courses.id = enrollements.courses_id
GROUP BY courses.id, courses.titre;
-- +-------------------+-----------------+
-- | CSS               |               4 |
-- | JavaScript        |               4 |
-- | PHP               |               3 |
-- | MySQL             |               3 |
-- | Python            |               3 |
-- | SQL Avance        |               3 |
-- | Excel             |               0 |
-- | Power BI          |               0 |
-- | Figma             |               0 |
-- | UI UX Design      |               0 |
-- | Photoshop         |               0 |
-- | Marketing Digital |               0 |
-- | SEO               |               0 |
-- | Social Media      |               0 |
-- | Anglais           |               0 |
-- | Francais          |               0 |
-- | Espagnol          |               0 |
-- | React JS          |               0 |
-- | Laravel           |               0 |
-- | Machine Learning  |               0 |
-- | Illustrator       |               0 |
-- | Git et GitHub     |               0 |
-- | Data Analysis     |               0 |
-- | Communication     |               0 |
-- +-------------------+-----------------+

SELECT courses.titre , SUM(lessons.duree_minutes) as Mintutes 
FROM courses 
LEFT JOIN lessons
ON courses.id = lessons.courses_id
GROUP BY courses.titre;
-- +-------------------+----------+
-- | titre             | Mintutes |
-- +-------------------+----------+
-- | CSS               |       70 |
-- | JavaScript        |       65 |
-- | PHP               |       85 |
-- | MySQL             |       70 |
-- | Python            |       90 |
-- | SQL Avance        |       75 |
-- | Excel             |     NULL |
-- | Power BI          |     NULL |
-- | Figma             |     NULL |
-- | UI UX Design      |     NULL |
-- | Photoshop         |     NULL |
-- | Marketing Digital |     NULL |
-- | SEO               |     NULL |
-- | Social Media      |     NULL |
-- | Anglais           |     NULL |
-- | Francais          |     NULL |
-- | Espagnol          |     NULL |
-- | React JS          |     NULL |
-- | Laravel           |     NULL |
-- | Machine Learning  |     NULL |
-- | Illustrator       |     NULL |
-- | Git et GitHub     |     NULL |
-- | Data Analysis     |     NULL |
-- | Communication     |     NULL |
-- +-------------------+----------+

SELECT users.nom , COUNT(enrollements.users_id) as total
FROM users 
LEFT JOIN enrollements
ON users.id = enrollements.users_id
GROUP by users.id
HAVING total >= 2;
-- +---------+-------+
-- | nom     | total |
-- +---------+-------+
-- | Ahmed   |     3 |
-- | Sara    |     3 |
-- | Youssef |     3 |
-- | Salma   |     3 |
-- | Omar    |     2 |
-- | Imane   |     2 |
-- | Mehdi   |     2 |
-- | Nadia   |     2 |
-- +---------+-------+