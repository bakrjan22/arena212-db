drop database if exists arena212;
create database arena212 CHARACTER SET utf8mb4 collate utf8mb4_unicode_ci;
use arena212;

create table joueurs (
    id int AUTO_INCREMENT primary key,
    pseudo varchar(255) NOT NULL UNIQUE,
    nom_complet varchar(255) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    ville varchar(255) NOT NULL,
    date_naissance DATE,
    date_inscription DATE
);
create table jeux (
    id int AUTO_INCREMENT primary key,
    titre varchar(255) NOT NULL UNIQUE,
    genre varchar(255) NOT NULL,
    plateforme enum('PC', 'Console', 'Mobile')
);
create table tournois (
    id int AUTO_INCREMENT primary key,
    nom varchar(255) NOT NULL,
    jeu_id int NOT NULL,
    ville varchar(255) NOT NULL,
    date_tournoi date NOT NULL,
    prize_pool DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(prize_pool >= 0),
    statut enum('a_venir','en_cours','termine') DEFAULT 'a_venir',
    FOREIGN KEY (jeu_id) REFERENCES jeux(id) ON DELETE CASCADE
);
create table inscriptions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    joueur_id int NOT NULL,
    tournoi_id int NOT NULL,
    date_inscription datetime DEFAULT CURRENT_TIMESTAMP,
    classement int CHECK(classement > 0),
    points INT NOT NULL DEFAULT 0 CHECK (points >= 0),
    FOREIGN KEY (joueur_id) REFERENCES joueurs(id) ON DELETE CASCADE,
    FOREIGN KEY (tournoi_id) REFERENCES tournois(id) ON DELETE CASCADE,
    UNIQUE (joueur_id, tournoi_id)
);

