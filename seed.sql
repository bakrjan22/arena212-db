USE arena212;

DELETE FROM jeux;
DELETE FROM joueurs;
DELETE FROM tournois;
DELETE FROM inscriptions;

INSERT INTO jeux (id,titre, genre, plateforme) VALUES
    (1,'Valorant', 'FPS', 'PC'),
    (2,'EA Sports FC 26', 'Sport', 'Console'),
    (3,'Tekken 8', 'Combat', 'Console'),
    (4,'Free Fire', 'Battle Royale', 'Mobile'),
    (5,'League of Legends', 'MOBA', 'PC'),
    (6,'Gran Turismo 7', 'Course', 'Console');

INSERT INTO joueurs (id,pseudo, nom_complet, email, ville, date_naissance, date_inscription) VALUES
    (1,'KingAmine',     'Amine Alaoui',       'amine.alaoui@mail.com',     'Rabat',      '2003-04-12', '2026-09-02'),
    (2,'ShadowYassine', 'Yassine Bennani',    'yassine.bennani@mail.com',  'Casablanca', '2002-11-23', '2026-09-05'),
    (3,'SalmaPro',      'Salma Idrissi',      'salma.idrissi@mail.com',    'Casablanca', '2004-01-30', '2026-09-10');

INSERT INTO tournois (nom, jeu_id, ville, date_tournoi, prize_pool, statut) VALUES
    ('Valo Cup Rabat',          1, 'Rabat',      '2026-11-07',  8000.00, 'termine'),
    ('FC Masters Casablanca',   2, 'Casablanca', '2026-11-21',  4000.00, 'termine'),
    ('Tekken Fight Night',      3, 'Tanger',     '2026-12-05',  3000.00, 'termine'),
    ('Free Fire Clash',         4, 'Marrakech',  '2026-12-16',  6000.00, 'en_cours'),
    ('LoL Campus League',       5, 'Agadir',     '2026-12-27', 12000.00, 'a_venir'),
    ('Valo Winter Showdown',    6, 'Casablanca', '2027-01-09', 15000.00, 'a_venir'),
    ('FC Derby Oujda',          2, 'Oujda',      '2027-01-23',  2500.00, 'a_venir'),
    ('Tekken Open Rabat',       3, 'Rabat',      '2027-01-30',  1500.00, 'a_venir');

INSERT INTO inscriptions (joueur_id, tournoi_id, classement, points) VALUES
    (1, 1,1, 100),
    (3, 2,2,  80),
    (2, 3,3,  60);