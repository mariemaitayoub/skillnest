# SkillNest — Base de données SQL

## Présentation du projet

**SkillNest** (`skillsnest`) est un projet de conception, d'alimentation et de manipulation d'une base de données relationnelle MySQL pour une plateforme de cours en ligne.

Il couvre le cycle complet d'une base de données SQL exécutée dans un conteneur Docker :
1. Création du schéma relationnel et des contraintes d'intégrité (`schema.sql`).
2. Insertion d'un jeu de données initial de 6 catégories et 25 cours (`seed.sql`).
3. Réalisation d'opérations CRUD (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) (`crud.sql`).
4. Exploration et statistiques avancées (`WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`, `GROUP BY`, `HAVING`, fonctions d'agrégation) (`queries.sql`).

### Structure du projet

| Fichier / Dossier | Rôle |
| :--- | :--- |
| `schema.sql` | Suppression éventuelle puis création de la base `skillsnest` et des tables `categorie` et `courses`. |
| `seed.sql` | Insertion des données initiales : 6 catégories et 25 cours (publiés et brouillons). |
| `crud.sql` | Opérations CRUD : ajout d'un cours en brouillon, publication (`UPDATE`), incrémentation des inscrits, remise de 20 % sur une catégorie et suppression (`DELETE`). |
| `queries.sql` | Requêtes de sélection, filtrage combiné, tri, valeurs distinctes et statistiques agrégées. |
| `docs/screenshots/` | Captures d'écran des exécutions SQL sous Docker. |

---

## Technologies utilisées

| Technologie | Version / Détails | Rôle |
| :--- | :--- | :--- |
| **MySQL** | `8.0` (image `mysql:8.0`, encodage `utf8mb4`) | Système de gestion de base de données relationnelle (SGBDR). |
| **SQL** | DDL & DML | Définition des tables, contraintes (`CHECK`, `FOREIGN KEY`, `UNIQUE`), CRUD et agrégations. |
| **Docker** | Conteneur `skillnest-db` (`3307:3306`) | Isolation et exécution reproductible du serveur MySQL. |
| **Git / GitHub** | Workflow par branches (`feat/*`, `docs/*`, `main`) | Suivi des versions et historique des fonctionnalités. |

---

## Informations et types de chaque table

La base `skillsnest` repose sur deux tables liées par une relation **1 à plusieurs (1:N)** : une catégorie peut contenir plusieurs cours (`courses.categorie_id` → `categorie.id`).

### 1. Table `categorie`

Stocke les thématiques de formation de la plateforme.

| Colonne | Type SQL | Contraintes | Description |
| :--- | :--- | :--- | :--- |
| `id` | `INT` | `AUTO_INCREMENT`, `PRIMARY KEY` | Identifiant unique de la catégorie. |
| `nom` | `VARCHAR(100)` | `NOT NULL`, `UNIQUE` | Nom unique de la catégorie. |
| `description` | `TEXT` | Nullable | Description détaillée de la catégorie. |
| `date_creation` | `DATE` | `NOT NULL`, `DEFAULT (CURRENT_DATE)` | Date de création (date du jour par défaut). |

### 2. Table `courses`

Stocke les cours proposés sur la plateforme.

| Colonne | Type SQL | Contraintes | Description |
| :--- | :--- | :--- | :--- |
| `id` | `INT` | `AUTO_INCREMENT`, `PRIMARY KEY` | Identifiant unique du cours. |
| `titre` | `VARCHAR(200)` | `NOT NULL` | Titre du cours. |
| `description` | `TEXT` | `NOT NULL` | Présentation du contenu du cours. |
| `formateur` | `VARCHAR(200)` | `NOT NULL` | Nom complet du formateur. |
| `niveau` | `VARCHAR(20)` | `NOT NULL`, `CHECK (niveau IN ('debutant', 'intermediaire', 'avance'))` | Niveau de difficulté du cours. |
| `langue` | `VARCHAR(2)` | `NOT NULL`, `DEFAULT 'fr'`, `CHECK (langue IN ('fr', 'ar', 'en'))` | Langue du cours (`fr` par défaut). |
| `duree` | `INT` | `NOT NULL`, `CHECK (duree > 0)` | Durée totale en heures (strictement positive). |
| `prix` | `DECIMAL(8, 2)` | `NOT NULL`, `DEFAULT 0`, `CHECK (prix >= 0)` | Prix du cours (`0.00` pour les cours gratuits). |
| `note` | `DECIMAL(2, 1)` | `NOT NULL`, `CHECK (note BETWEEN 0 AND 5)` | Note moyenne sur 5. |
| `nombre_inscrit` | `INT` | `NOT NULL`, `DEFAULT 0`, `CHECK (nombre_inscrit >= 0)` | Nombre total d'étudiants inscrits. |
| `statut` | `VARCHAR(20)` | `NOT NULL`, `DEFAULT 'brouillon'`, `CHECK (statut IN ('publie', 'brouillon'))` | État de publication du cours. |
| `date_publication` | `DATE` | Nullable | Date de mise en ligne (`NULL` si brouillon). |
| `categorie_id` | `INT` | `FOREIGN KEY` (`fk_course_category`) → `categorie(id)` | Catégorie associée (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`). |

---

## Commandes Docker et MySQL utilisées

### Commandes Docker

```bash
# Créer et démarrer le conteneur MySQL 8.0 (port hôte 3307 -> port conteneur 3306)
docker run -d --name skillnest-db -e MYSQL_ROOT_PASSWORD=votre_mot_de_passe -p 3307:3306 mysql:8.0

# Vérifier les conteneurs en cours d'exécution (ou tous les conteneurs)
docker ps
docker ps -a

# Démarrer le conteneur s'il est arrêté
docker start skillnest-db

# Ouvrir une session interactive MySQL dans le conteneur (Git Bash sous Windows : ajouter winpty)
winpty docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4

# Ouvrir un shell bash à l'intérieur du conteneur
docker exec -it skillnest-db bash
```

### Commandes MySQL (inspection et vérification)

```sql
-- Afficher toutes les bases de données
SHOW DATABASES;

-- Sélectionner la base de données du projet
USE skillsnest;

-- Lister les tables de la base
SHOW TABLES;

-- Inspecter la structure et les types de chaque table
DESCRIBE categorie;
DESCRIBE courses;
```

---

## Ordre d'exécution des scripts

Les scripts doivent être exécutés dans l'ordre suivant afin de garantir la présence de la base, des tables et des données avant les manipulations et analyses :

1. **`schema.sql`** — (Ré)initialise la base `skillsnest` et crée les tables `categorie` et `courses`.
2. **`seed.sql`** — Insère les 6 catégories et les 25 cours initiaux.
3. **`crud.sql`** — Teste les opérations d'ajout, de modification et de suppression sur `courses`.
4. **`queries.sql`** — Exécute les requêtes d'exploration, de tri et de statistiques agrégées.

> **Note :** `schema.sql`, `seed.sql` et `crud.sql` contiennent `USE skillsnest;`, tandis que `queries.sql` nécessite de passer la base `skillsnest` en argument (ou d'avoir exécuté `USE skillsnest;` au préalable).

### 1. Exécution avec Docker (Bash / Git Bash)

```bash
# Stocker le mot de passe MySQL dans la variable de session
read -s -p "MySQL password: " PASS; echo

# 1. Création de la base et des tables
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root --default-character-set=utf8mb4 < schema.sql

# 2. Insertion des données initiales
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root --default-character-set=utf8mb4 < seed.sql

# 3. Opérations CRUD
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root -t -vv --default-character-set=utf8mb4 < crud.sql

# 4. Requêtes d'analyse et statistiques
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root -t -vv --default-character-set=utf8mb4 skillsnest < queries.sql
```

### 2. Exécution avec un client MySQL local (`mysql>`)

```sql
SOURCE schema.sql;
SOURCE seed.sql;
SOURCE crud.sql;
USE skillsnest;
SOURCE queries.sql;
```

---

## Captures d'écran (Exécution sous Docker)

### 1. Schéma et tables (`schema.sql`)
![Tables créées](docs/screenshots/01-schema.png)

### 2. Données initiales (`seed.sql`)
![Données insérées](docs/screenshots/02-seed.png)

### 3. Opérations CRUD (`crud.sql`)
**Ajout d'un cours et vérification du brouillon :**
![CRUD Insert et brouillon](docs/screenshots/crud/01-insert-draft.png)

**Publication et mises à jour (`UPDATE`) :**
![CRUD Updates](docs/screenshots/crud/02-updates.png)

**Vérification et suppression (`DELETE`) :**
![CRUD Delete](docs/screenshots/crud/03-delete.png)

### 4. Requêtes et statistiques (`queries.sql`)
**Liste complète des cours (`SELECT *`) :**
![Select all](docs/screenshots/queries/01-select-all.png)

**Projection (`titre`, `formateur`, `prix`) :**
![Select columns](docs/screenshots/queries/02-select-columns.png)

**Filtres combinés et tri (`WHERE`, `ORDER BY`, `LIMIT`) :**
![Filtres et tri](docs/screenshots/queries/03-filters-sorting.png)

**Formateurs sans note (`DISTINCT`) et statistiques agrégées :**
![Distinct et statistiques](docs/screenshots/queries/04-distinct-stats.png)
