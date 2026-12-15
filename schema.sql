DROP DATABASE IF EXISTS arena212;
CREATE DATABASE arena212 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE arena212;

CREATE TABLE jeux (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    titre      VARCHAR(100) NOT NULL UNIQUE,
    genre      VARCHAR(50)  NOT NULL,
    plateforme ENUM('PC', 'Console', 'Mobile')
);

CREATE TABLE joueurs (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    pseudo           VARCHAR(50)  NOT NULL UNIQUE,
    nom_complet      VARCHAR(100) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    ville            VARCHAR(50)  NOT NULL,
    date_naissance   DATE,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE tournois (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(100) NOT NULL,
    jeu_id        INT NOT NULL,
    ville         VARCHAR(50)  NOT NULL,
    date_tournoi  DATE NOT NULL,
    prize_pool_dh DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (prize_pool_dh >= 0),
    statut        ENUM('a_venir', 'en_cours', 'termine') NOT NULL DEFAULT 'a_venir',
    CONSTRAINT fk_tournois_jeu FOREIGN KEY (jeu_id)
    REFERENCES jeux(id) ON DELETE RESTRICT
);

CREATE TABLE inscriptions (
    joueur_id        INT NOT NULL,
    tournoi_id       INT NOT NULL,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    classement_final INT NULL,
    points_gagnes    INT NOT NULL DEFAULT 0,
    PRIMARY KEY (joueur_id, tournoi_id),
    CONSTRAINT chk_classement CHECK (classement_final IS NULL OR classement_final > 0),
    CONSTRAINT chk_points CHECK (points_gagnes >= 0),
    CONSTRAINT fk_insc_joueur FOREIGN KEY (joueur_id)
        REFERENCES joueurs(id) ON DELETE CASCADE,
    CONSTRAINT fk_insc_tournoi FOREIGN KEY (tournoi_id)
        REFERENCES tournois(id) ON DELETE CASCADE
);