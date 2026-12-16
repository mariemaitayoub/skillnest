DROP DATABASE IF EXISTS skillsnest;

CREATE DATABASE skillsnest;

USE skillsnest;

CREATE TABLE
    categorie (
        id int auto_increment primary key,
        nom VARCHAR(100) NOT NULL UNIQUE,
        description TEXT,
        date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
    );

CREATE TABLE
    courses (
        id int AUTO_INCREMENT PRIMARY KEY,
        titre VARCHAR(200) NOT NULL,
        description TEXT NOT NULL,
        formateur VARCHAR(200) NOT NULL,
        niveau VARCHAR(20) NOT NULL CHECK (niveau IN ("debutant", "intermediaire", "avance")),
        langue varchar(2) not null default 'fr' check (langue IN ('fr', 'ar', 'en')),
        duree INT NOT NULL CHECK (duree > 0),
        prix DECIMAL(8, 2) NOT NULL DEFAULT 0 CHECK (prix >= 0),
        note DECIMAL(2, 1) NOT NULL CHECK (note BETWEEN 0 AND 5),
        nombre_inscrit INT NOT NULL DEFAULT 0 CHECK (nombre_inscrit >= 0),
        statut VARCHAR(20) NOT NULL DEFAULT 'brouillon' CHECK (statut IN ('publie', 'brouillon')),
        date_publication DATE,
        categorie_id INT ,       
        CONSTRAINT fk_course_category 

        FOREIGN KEY (categorie_id)
        REFERENCES categorie(id)

        ON DELETE RESTRICT 
        ON UPDATE CASCADE
    );
    
