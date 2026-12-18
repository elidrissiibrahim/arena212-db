USE arena212;

-- niveau 1 "lire"
 SELECT * FROM joueurs;

 SELECT pseudo , ville FROM joueurs;

 SELECT DISTINCT ville FROM joueurs;
 
 -- miveau 4. filtrer
SELECT * FROM tournois WHERE statut = 'a_venir';

SELECT * FROM joueurs WHERE ville IN ('Casablanca', 'Rabat');

SELECT * FROM tournois WHERE prize_pool_dh > 5000;

SELECT * FROM tournois WHERE date_tournoi >= '2026-12-01' AND date_tournoi < '2027-01-01';

SELECT * FROM joueurs WHERE pseudo LIKE '%king%';

-- -- niveau 3 "trier et limiter"

SELECT * FROM tournois ORDER BY date_tournoi DESC;

SELECT * FROM tournois ORDER BY prize_pool_dh DESC
LIMIT 3;

SELECT * FROM joueurs ORDER BY date_inscription DESC
LIMIT 5;

-- -- niveau 4 "Calculer"

SELECT COUNT(*) AS total_joueurs FROM joueurs;

SELECT
    SUM(prize_pool_dh) AS total_prize_pool,
    AVG(prize_pool_dh) AS moyenne_prize_pool,
    MIN(prize_pool_dh) AS minimum_prize_pool,
    MAX(prize_pool_dh) AS maximum_prize_pool
FROM tournois;

SELECT COUNT(*) AS nombre_inscrits FROM inscriptions
WHERE tournoi_id = 1;

-- niveau 5 "Regrouper"

SELECT ville, COUNT(*) AS nombre_joueurs FROM joueurs
GROUP BY ville;

SELECT jeu_id, COUNT(*) AS nombre_tournois FROM tournois
GROUP BY jeu_id;

SELECT ville, COUNT(*) AS nombre_joueurs FROM joueurs
GROUP BY ville
HAVING COUNT(*) >= 3;