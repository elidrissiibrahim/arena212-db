
USE arena212;

INSERT INTO jeux (id, titre, genre, plateforme) VALUES
(1, 'Valorant', 'FPS', 'PC'),
(2, 'FIFA 26', 'Sport', 'Console'),
(3, 'Mortal Kombat 1', 'Combat', 'Console'),
(4, 'Fortnite', 'Battle Royale', 'PC'),
(5, 'League of Legends', 'MOBA', 'PC'),
(6, 'Rocket League', 'Sport', 'Console');

INSERT INTO joueurs
(id, pseudo, nom_complet, email, ville, date_naissance)
VALUES
(1, 'KingPro', 'Ahmed Benali', 'ahmed1@gmail.com', 'Casablanca', '2002-05-12'),
(2, 'ShadowX', 'Youssef Alaoui', 'youssef2@gmail.com', 'Rabat', '2001-08-20'),
(3, 'DarkWolf', 'Omar Idrissi', 'omar3@gmail.com', 'Tanger', '2003-02-15'),
(4, 'NinjaKing', 'Hamza Amrani', 'hamza4@gmail.com', 'Marrakech', '2002-11-10'),
(5, 'ProGamer', 'Mehdi Karim', 'mehdi5@gmail.com', 'Agadir', '2000-06-25'),
(6, 'DragonX', 'Anas Bennis', 'anas6@gmail.com', 'Oujda', '2001-04-18'),
(7, 'Ghost99', 'Bilal Tazi', 'bilal7@gmail.com', 'Casablanca', '2003-09-05'),
(8, 'SniperPro', 'Sami Fassi', 'sami8@gmail.com', 'Rabat', '2002-01-30'),
(9, 'FireBoy', 'Amine Chraibi', 'amine9@gmail.com', 'Tanger', '2001-12-14'),
(10, 'IceQueen', 'Sara Mansouri', 'sara10@gmail.com', 'Marrakech', '2003-07-22'),
(11, 'MasterX', 'Karim Haddad', 'karim11@gmail.com', 'Agadir', '2000-03-11'),
(12, 'Thunder', 'Reda El Fassi', 'reda12@gmail.com', 'Oujda', '2002-10-08'),
(13, 'BlackKing', 'Soufiane Naji', 'soufiane13@gmail.com', 'Casablanca', '2001-05-19'),
(14, 'SpeedX', 'Imad Zahraoui', 'imad14@gmail.com', 'Rabat', '2003-04-27'),
(15, 'LegendPro', 'Zakaria Boulahya', 'zakaria15@gmail.com', 'Tanger', '2002-12-03'),
(16, 'CrazyFox', 'Ayoub Saidi', 'ayoub16@gmail.com', 'Marrakech', '2001-06-16'),
(17, 'WolfKing', 'Rachid El Amrani', 'rachid17@gmail.com', 'Agadir', '2000-09-21'),
(18, 'CyberX', 'Ismail Bennani', 'ismail18@gmail.com', 'Oujda', '2003-01-09'),
(19, 'NewPlayer', 'Khalid Mansour', 'khalid19@gmail.com', 'Casablanca', '2002-07-13'),
(20, 'NoobMaster', 'Adil Karim', 'adil20@gmail.com', 'Rabat', '2001-02-28');

INSERT INTO tournois
(id, nom, jeu_id, ville, date_tournoi, prize_pool_dh, statut)
VALUES
(1, 'Arena Valorant Cup', 1, 'Casablanca', '2026-12-05', 10000, 'termine'),
(2, 'FIFA Champions', 2, 'Rabat', '2026-12-12', 8000, 'termine'),
(3, 'Mortal Kombat Battle', 3, 'Tanger', '2026-12-16', 5000, 'en_cours'),
(4, 'Fortnite Challenge', 4, 'Marrakech', '2026-12-20', 12000, 'a_venir'),
(5, 'League of Legends Cup', 5, 'Agadir', '2027-01-10', 15000, 'a_venir'),
(6, 'Rocket League Masters', 6, 'Oujda', '2027-01-24', 6000, 'a_venir'),
(7, 'Arena Gaming February', 1, 'Casablanca', '2027-02-14', 20000, 'a_venir'),
(8, 'Winter Gaming Cup', 4, 'Rabat', '2027-02-21', 7000, 'a_venir');

INSERT INTO inscriptions
(joueur_id, tournoi_id, classement_final, points_gagnes)
VALUES
(1, 1, 1, 100),
(2, 1, 2, 80),
(3, 1, 3, 60),
(4, 1, 4, 40),
(5, 1, 5, 30),
(6, 1, 6, 20),
(7, 1, 7, 10),
(8, 1, 8, 5),

(9, 2, 1, 100),
(10, 2, 2, 80),
(11, 2, 3, 60),
(12, 2, 4, 40),
(13, 2, 5, 30),
(14, 2, 6, 20),
(15, 2, 7, 10),

(1, 3, NULL, 0),
(2, 3, NULL, 0),
(3, 3, NULL, 0),
(4, 3, NULL, 0),
(5, 3, NULL, 0),
(6, 3, NULL, 0),

(7, 4, NULL, 0),
(8, 4, NULL, 0),
(9, 4, NULL, 0),
(10, 4, NULL, 0),
(11, 4, NULL, 0),

(12, 5, NULL, 0),
(13, 5, NULL, 0),
(14, 5, NULL, 0),
(15, 5, NULL, 0),
(16, 5, NULL, 0),

(2, 6, NULL, 0),
(4, 6, NULL, 0),
(6, 6, NULL, 0),
(8, 6, NULL, 0),
(10, 6, NULL, 0),

(13, 7, NULL, 0),
(15, 7, NULL, 0),
(17, 7, NULL, 0),
(18, 7, NULL, 0);
