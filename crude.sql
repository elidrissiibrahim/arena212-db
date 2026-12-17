USE arena212;

-- insertion

INSERT INTO inscriptions (joueur_id,tournoi_id)
VALUES (1,1);

-- modification

SELECT * FROM tournois WHERE id = 1;
UPDATE tournois SET statut = 'en_cours' WHERE id = 1;

SELECT * FROM inscriptions WHERE joueur_id = 1 AND tournoi_id = 1;

UPDATE inscriptions SET classement_final = 1,points_gagnes = 100
WHERE joueur_id = 1 AND tournoi_id = 1;

SELECT * FROM tournois WHERE id = 1;

UPDATE tournois SET statut = 'termine' WHERE id = 1;

-- suprission

SELECT * FROM inscriptions WHERE joueur_id = 2 AND tournoi_id = 2;

DELETE FROM inscriptions WHERE joueur_id = 2 AND tournoi_id = 2;
