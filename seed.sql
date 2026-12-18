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
    (6,'Gran Turismo 7', 'Course', 'Console'),
    (7, 'Counter Strike 2', 'FPS', 'PC'),
    (8, 'Fortnite', 'Battle Royale', 'PC'),
    (9, 'Minecraft', 'Sandbox', 'PC'),
    (10, 'Call of Duty Warzone', 'FPS', 'Console'),
    (11, 'PUBG Mobile', 'Battle Royale', 'Mobile'),
    (12, 'Rocket League', 'Sport', 'Console');

INSERT INTO joueurs (id,pseudo, nom_complet, email, ville, date_naissance, date_inscription) VALUES
    (1,'KingAmine',     'Amine Alaoui',       'amine.alaoui@mail.com',     'Rabat',      '2003-04-12', '2026-09-02'),
    (2,'ShadowYassine', 'Yassine Bennani',    'yassine.bennani@mail.com',  'Casablanca', '2002-11-23', '2026-09-05'),
    (3,'SalmaPro',      'Salma Idrissi',      'salma.idrissi@mail.com',    'Casablanca', '2004-01-30', '2026-09-10'),
    (4, 'ProHicham', 'Hicham Tazi', 'hicham.tazi@mail.com', 'Tanger', '2003-06-15', '2026-09-12'),
    (5, 'NinjaSara', 'Sara El Amrani', 'sara.elamrani@mail.com', 'Marrakech', '2005-02-20', '2026-09-15'),
    (6, 'DarkOmar', 'Omar Fassi', 'omar.fassi@mail.com', 'Fes', '2002-08-11', '2026-09-18'),
    (7, 'MVPYounes', 'Younes Chraibi', 'younes.chraibi@mail.com', 'Agadir', '2004-03-09', '2026-09-20'),
    (8, 'QueenLina', 'Lina Berrada', 'lina.berrada@mail.com', 'Oujda', '2003-12-25', '2026-09-22'),
    (9, 'GhostMehdi', 'Mehdi Naciri', 'mehdi.naciri@mail.com', 'Rabat', '2001-07-17', '2026-09-25'),
    (10, 'FireAdam', 'Adam Saidi', 'adam.saidi@mail.com', 'Casablanca', '2005-05-05', '2026-09-28');

INSERT INTO tournois (id,nom, jeu_id, ville, date_tournoi, prize_pool, statut) VALUES
    (1,'Valo Cup Rabat',          1, 'Rabat',      '2026-11-07',  8000.00, 'termine'),
    (2,'FC Masters Casablanca',    2, 'Casablanca', '2026-11-21',  4000.00, 'termine'),
    (3,'Tekken Fight Night',      3, 'Tanger',     '2026-12-05',  3000.00, 'termine'),
    (4,'Free Fire Clash',         4, 'Marrakech',  '2026-12-16',  6000.00, 'en_cours'),
    (5,'LoL Campus League',       5, 'Agadir',     '2026-12-27', 12000.00, 'a_venir'),
    (6,'Valo Winter Showdown',    6, 'Casablanca', '2027-01-09', 15000.00, 'a_venir'),
    (7,'FC Derby Oujda',          2, 'Oujda',      '2027-01-23',  2500.00, 'a_venir'),
    (8,'Tekken Open Rabat',       3, 'Rabat',      '2027-01-30',  1500.00, 'a_venir'),
    (9, 'CS2 Pro League', 7, 'Tanger', '2027-02-05', 9000.00, 'a_venir'),
    (10, 'Fortnite Battle Cup', 8, 'Rabat', '2027-02-12', 7000.00, 'a_venir'),
    (11, 'Minecraft Challenge', 9, 'Fes', '2027-02-19', 2000.00, 'a_venir'),
    (12, 'Warzone Championship', 10, 'Casablanca', '2027-02-25', 10000.00, 'a_venir'),
    (13, 'PUBG Mobile Masters', 11, 'Marrakech', '2027-03-05', 5000.00, 'a_venir'),
    (14, 'Rocket League Cup', 12, 'Agadir', '2027-03-12', 3500.00, 'a_venir');

INSERT INTO inscriptions (joueur_id, tournoi_id, classement, points) VALUES
    (1, 1,1, 100),
    (3, 2,2,  80),
    (2, 3,3,  60),
    (4, 4, 1, 100),
    (5, 5, 2, 80),
    (6, 6, 1, 100),
    (7, 2, 3, 60),
    (8, 8, 1, 100),
    (9, 9, 2, 80),
    (10, 10, 1, 100),
    (1, 11, 3, 60),
    (2, 12, 1, 100),
    (3, 13, 2, 80),
    (4, 14, 1, 100);