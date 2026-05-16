# Bienvenue dans  Job Track Region 
JobTrack Region

Gestion de ta recherche d’emploi par région et période.  
Objectif : cibler tes CV par zone, filtrer les offres, et savoir si une offre t’oblige à modifier ton calendrier.

---

Démarrage rapide
git clone https://github.com/tonuser/jobtrack-region.git
cd jobtrack-region
bundle install
rails db:create db:migrate db:seed
rails s
---

Schéma de base de données

Ignorer les offres d’une région

Gère le fait d’ignorer les offres d’une région ou de ne pas lancer de recherche dessus sur une période donnée.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **user_id** | bigint | FK → users |
| **region_id** | bigint | FK → regions |
| **ignore** | boolean | `true` = ignorer les offres. `false` = ne pas lancer de recherche |
| **start_date** | date | Début de la règle. Ex: `2026-04-01` |
| **end_date** | date | Fin de la règle. Ex: `2026-04-30` |
| **reason** | string | Optionnel. Ex: "Hors budget", "Pas dispo" |
| **created_at** | datetime |  |
Régions

Une région a plusieurs liens vers des sites d’offres et appartient à plusieurs villes via .
| Colonne | Type | Description |
| **id** | bigint | PK |
| **name** | string | Ex: "Île-de-France" |
| **job_board_urls** | text[] | Liens Pôle Emploi, LinkedIn, Indeed pour la région |
| **created_at** | datetime |  |
Villes
| Colonne | Type | Description |
| **id** | bigint | PK |
| **name** | string | Ex: "Lyon" |
| **postal_code** | string |  |
Liaison régions ↔ villes

Relation many-to-many.
| Colonne | Type | Description |
| **region_id** | bigint | FK → regions |
| **city_id** | bigint | FK → cities |
Secteurs d’activité
| Colonne | Type | Description |
| **id** | bigint | PK |
| **name** | string | Ex: "Tech", "Santé", "Industrie" |
Métiers
| Colonne | Type | Description |
| **id** | bigint | PK |
| **sector_id** | bigint | FK → sectors |
| **name** | string | Ex: "Développeur Ruby", "Chef de projet" |
Entreprises
| Colonne | Type | Description |
| **id** | bigint | PK |
| **name** | string | Nom entreprise |
| **city_id** | bigint | FK → cities |
| **sector_id** | bigint | FK → sectors |
| **website** | string |  |
Périodes de recherche

Une période appartient à 1 région et 1 user. Elle a beaucoup d’offres.  
Exemple : période "Mois d’avril" du 01/04/2026 au 30/04/2026.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **user_id** | bigint | FK → users |
| **region_id** | bigint | FK → regions |
| **name** | string | Ex: "Avril 2026 - Lyon" |
| **start_date** | date | 2026-04-01 |
| **end_date** | date | 2026-04-30 |
Dates de présence dans la région

Stocke quand tu seras physiquement dans la région pour les entretiens.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **period_id** | bigint | FK → periods |
| **start_date** | date |  |
| **end_date** | date |  |
| **location** | string | Ville précise si besoin |
Offres d’emploi

Une offre appartient à un secteur, une période, une ville, une entreprise.  
Une offre d’emploi a beaucoup de CV via .
| Colonne | Type | Description |
| **id** | bigint | PK |
| **company_id** | bigint | FK → companies |
| **period_id** | bigint | FK → periods |
| **job_id** | bigint | FK → jobs |
| **sector_id** | bigint | FK → sectors |
| **location_city_id** | bigint | FK → cities |
| **title** | string | Intitulé du poste |
| **description** | text |  |
| **salary_min** | integer | Salaire min visé |
| **salary_max** | integer | Salaire max visé |
| **contract_type** | string | CDI, CDD, Freelance |
| **keywords** | text[] | Mots-clés pour matcher le CV |
| **source_url** | string | Lien vers l’offre |
| **bypassed** | boolean | `true` si tu passes devant l’offre sans postuler |
CV versionnés qui expirent

1 CV appartient à 1 user et 1 région. Il est modifié en fonction des mots-clés, nom de job, salaire visé.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **user_id** | bigint | FK → users |
| **region_id** | bigint | FK → regions |
| **title** | string | Titre du CV ciblé |
| **target_job_name** | string | Intitulé visé |
| **target_salary** | integer | Salaire visé |
| **keywords** | text[] | Mots-clés adaptés |
| **content** | jsonb | Contenu structuré du CV |
| **expires_at** | datetime | Date d’expiration du CV |
| **created_at** | datetime |  |
Postulations

Liaison offre ↔ CV. Permet de voir si l’offre t’oblige à modifier ton calendrier.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **job_offer_id** | bigint | FK → job_offers |
| **cv_version_id** | bigint | FK → cv_versions |
| **status** | string | `pending`, `sent`, `rejected`, `interview` |
| **requires_calendar_change** | boolean | `true` si l’offre nécessite de modifier tes `region_stays` |
| **applied_at** | datetime |  |
Données profil externe

Stocke les données LinkedIn, Facebook, etc. avec expiration.
| Colonne | Type | Description |
| **id** | bigint | PK |
| **user_id** | bigint | FK → users |
| **profile_id** | string | ID LinkedIn/Facebook |
| **data_type** | string | `job_title`, `description`, `location`, `skills` |
| **value** | text | Valeur |
| **expires_at** | datetime | Date d’expiration |
| **created_at** | datetime |  |
---

Logique métier clé

Résumé d’une période  
Une  affiche un résumé auto des métiers, offres d’emploi, secteurs, contrats, villes présentes sur la période.
period.summary
# => { jobs: ["Dev Backend"], sectors: ["Tech"], contracts: ["CDI"], cities: ["Lyon"], offers_count: 12 }
Impact calendrier  
Avant de postuler, on vérifie si l’offre est dans une  où tu as un  qui couvre la date d’entretien.  
Si non → . Tu décides de modifier ton séjour ou d’ignorer.

Passer devant les offres  
Si tu ne réponds à aucune offre d’une région sur la période, tu passes devant :  sur les offres.  
Évite de re-scanner les mêmes offres le mois suivant.

---

Exemple de seed
region = Region.create!(name: "Auvergne-Rhône-Alpes", job_board_urls: ["https://pole-emploi.fr/ara"])
period = Period.create!(name: "Avril 2026", region: region, user: user, start_date: "2026-04-01", end_date: "2026-04-30")
RegionStay.create!(period: period, start_date: "2026-04-10", end_date: "2026-04-15")

IgnoreRule.create!(user: user, region: region, ignore: true, start_date: "2026-05-01", end_date: "2026-05-31")

cv = CvVersion.create!(
  user: user,
  region: region,
  title: "Dev Rails Lyon",
  target_job_name: "Backend Developer",
  target_salary: 45000,
  keywords: ["Ruby", "Rails", "PostgreSQL"],
  expires_at: 30.days.from_now
)
---
# job-track-region
