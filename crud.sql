USE skillsnest;

INSERT INTO courses (
    titre, description, formateur, niveau, langue, duree, prix, note, nombre_inscrit, statut, date_publication, categorie_id
) VALUES (
    'API REST avec Node.js','Créer des API sécurisées et performantes avec Express.','Achraf Bennani','intermediaire','fr',18,350.00,4.7,0,'brouillon',NULL,1
);
SELECT id, titre, statut, date_publication 
FROM courses 
WHERE id = 22 AND statut = 'brouillon';

UPDATE courses
SET statut = 'publie',
    date_publication = CURDATE()
WHERE id = 22 AND statut = 'brouillon';

SELECT id, titre, statut, date_publication 
FROM courses 
WHERE id = 22;

UPDATE courses 
SET nombre_inscrit = nombre_inscrit+1
WHERE id = 1;

update courses
SET prix = prix *0.8
where categorie_id = 2;

select * from courses
WHERE id = 7;
DELETE FROM courses WHERE id = 7;
