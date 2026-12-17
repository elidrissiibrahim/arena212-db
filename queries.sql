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