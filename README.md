# SkillNest — Base de données SQL

Projet de conception et manipulation d'une base de données relationnelle MySQL pour une plateforme de cours en ligne (**SkillNest** / `skillsnest`).

## Structure du projet

| Fichier | Description |
| :--- | :--- |
| `schema.sql` | Création de la base de données `skillsnest` et des tables `categorie` et `courses` avec contraintes d'intégrité (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE`, `DEFAULT`). |
| `seed.sql` | Insertion des données initiales : 6 catégories et 25 cours répartis par catégorie, niveau, langue et statut. |
| `crud.sql` | Opérations CRUD : ajout d'un cours en brouillon, publication (`UPDATE`), incrémentation des inscriptions, application d'une remise et suppression (`DELETE`). |
| `queries.sql` | Requêtes d'exploration et d'analyse : filtres combinés (`WHERE`, `BETWEEN`, `LIKE`, `IN`), tri (`ORDER BY`, `LIMIT`), valeurs distinctes et statistiques agrégées (`COUNT`, `AVG`, `MIN`, `MAX`, `SUM`). |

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

## Ordre d'exécution (MySQL)

Exécuter les scripts SQL dans l'ordre suivant depuis un client MySQL (MySQL Workbench, phpMyAdmin ou CLI) :

```sql
SOURCE schema.sql;
SOURCE seed.sql;
SOURCE crud.sql;
SOURCE queries.sql;
```

Ou en ligne de commande :

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < crud.sql
mysql -u root -p skillsnest < queries.sql
```

> **Note :** `schema.sql`, `seed.sql` et `crud.sql` contiennent `USE skillsnest;`, tandis que `queries.sql` s'exécute directement sur la base `skillsnest` sélectionnée.
