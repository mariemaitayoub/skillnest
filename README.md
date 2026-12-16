# SkillNest — Base de données SQL

Projet de conception et manipulation d'une base de données relationnelle MySQL pour une plateforme de cours en ligne (**SkillNest** / `skillsnest`).

## Structure du projet

| Fichier / Dossier | Description |
| :--- | :--- |
| `schema.sql` | Création de la base de données `skillsnest` et des tables `categorie` et `courses` avec contraintes d'intégrité (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE`, `DEFAULT`). |
| `seed.sql` | Insertion des données initiales : 6 catégories et 25 cours répartis par catégorie, niveau, langue et statut. |
| `crud.sql` | Opérations CRUD : ajout d'un cours en brouillon, publication (`UPDATE`), incrémentation des inscriptions, application d'une remise et suppression (`DELETE`). |
| `queries.sql` | Requêtes d'exploration et d'analyse : filtres combinés (`WHERE`, `BETWEEN`, `LIKE`, `IN`), tri (`ORDER BY`, `LIMIT`), valeurs distinctes et statistiques agrégées (`COUNT`, `AVG`, `MIN`, `MAX`, `SUM`). |
| `docs/screenshots/` | Captures d'écran de l'exécution des scripts SQL sous Docker (`mysql:8.0`). |

## Schéma de la base de données

### Table `categorie`
- `id` : identifiant unique auto-incrémenté (`PRIMARY KEY`)
- `nom` : nom de la catégorie (`VARCHAR(100)`, `NOT NULL`, `UNIQUE`)
- `description` : description de la catégorie (`TEXT`)
- `date_creation` : date de création (`DATE`, par défaut `CURRENT_DATE`)

### Table `courses`
- `id` : identifiant unique auto-incrémenté (`PRIMARY KEY`)
- `titre`, `description`, `formateur` : informations principales du cours
- `niveau` : `debutant`, `intermediaire` ou `avance`
- `langue` : `fr` (par défaut), `ar` ou `en`
- `duree` : durée en heures (`> 0`)
- `prix` : prix du cours (`>= 0`, par défaut `0`)
- `note` : note comprise entre `0` et `5`
- `nombre_inscrit` : nombre d'inscrits (`>= 0`, par défaut `0`)
- `statut` : `publie` ou `brouillon` (par défaut `brouillon`)
- `date_publication` : date de publication (`DATE`, nullable pour les brouillons)
- `categorie_id` : clé étrangère vers `categorie(id)` (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`)

## Ordre d'exécution

### 1. Avec Docker (`mysql:8.0` — conteneur `skillnest-db`)

```bash
# Stocker le mot de passe MySQL dans la session (optionnel)
read -s -p "MySQL password: " PASS; echo

# 1. Création de la base et des tables
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root < schema.sql

# 2. Insertion des données initiales
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root --default-character-set=utf8mb4 < seed.sql

# 3. Opérations CRUD
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root -t -vv --default-character-set=utf8mb4 < crud.sql

# 4. Requêtes d'analyse et statistiques
docker exec -i -e MYSQL_PWD="$PASS" skillnest-db mysql -u root -t -vv --default-character-set=utf8mb4 skillsnest < queries.sql
```

### 2. Avec un client MySQL local

```sql
SOURCE schema.sql;
SOURCE seed.sql;
SOURCE crud.sql;
SOURCE queries.sql;
```

> **Note :** `schema.sql`, `seed.sql` et `crud.sql` contiennent `USE skillsnest;`, tandis que `queries.sql` s'exécute directement sur la base `skillsnest` sélectionnée.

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
