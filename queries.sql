SELECT * FROM courses;
SELECT titre ,formateur, prix FROM courses;



SELECT * FROM courses
WHERE statut = 'publie' AND prix = 0 AND langue = 'fr' AND niveau = 'debutant';

SELECT * FROM courses
WHERE prix BETWEEN 100 AND 300 
AND titre LIKE '%JavaScript%'
AND langue in ('ar','en');


SELECT * FROM courses 
ORDER BY  date_publication DESC 
LIMIT 5;

SELECT DISTINCT formateur 
FROM courses
WHERE note is NULL ;

SELECT 
    COUNT(*) AS nb_cours_publies,
    ROUND (AVG(PRIX,2) AS moyenne_prix ),
    MIN(prix) AS prix_min,
    MAX(prix) AS prix_max,
    SUM(nombre_inscrit) AS total_inscrits,
    SUM(prix * nombre_inscrit) AS ca_theorique
FROM courses
WHERE statut = 'publie';


