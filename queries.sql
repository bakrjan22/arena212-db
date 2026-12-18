USE arena212;

SELECT * FROM joueurs;

SELECT pseudo,ville FROM joueurs;

SELECT DISTINCT ville FROM joueurs;

SELECT * FROM tournois WHERE statut = "a_venir";

SELECT * FROM joueurs WHERE ville = "Casablanca" OR ville = "Rabat";

SELECT * FROM tournois WHERE prize_pool > 5000;

SELECT * FROM tournois WHERE date_tournoi LIKE '%2026-12%';

SELECT * FROM joueurs WHERE pseudo LIKE '%king%';

SELECT * FROM tournois ORDER BY date_tournoi DESC;

SELECT * FROM tournois ORDER BY prize_pool DESC LIMIT 3;

SELECT * FROM inscriptions ORDER BY date_inscription DESC LIMIT 5;

SELECT COUNT(*) FROM joueurs;

SELECT 
    SUM(prize_pool) / COUNT(*) AS Moyen,
    MIN(prize_pool) AS Minimum,
    MAX(prize_pool) AS Maximum
FROM tournois;

SELECT 
    ville,
    COUNT(*) as Nombre_joueurs
FROM joueurs GROUP BY ville;

SELECT
    jeu_id,
    COUNT(*) as tournois
FROM tournois GROUP BY jeu_id;

SELECT 
    ville,
    COUNT(*) as Nombre_joueurs
FROM joueurs GROUP BY ville
HAVING COUNT(*) >= 3;

SELECT 
    tournois.nom,
    jeux.titre
FROM tournois
INNER JOIN jeux
ON tournois.id = jeux.id;

SELECT
    joueurs.pseudo
FROM joueurs
INNER JOIN inscriptions
    ON joueurs.id = inscriptions.joueur_id
WHERE inscriptions.tournoi_id = 2;

SELECT
    joueurs.pseudo,
    tournois.nom AS nom_tournoi,
    jeux.titre AS titre_jeux
FROM joueurs
INNER JOIN inscriptions
    ON joueurs.id = inscriptions.joueur_id
INNER JOIN tournois
    ON tournois.id = inscriptions.tournoi_id
INNER JOIN jeux
    ON jeux.id = tournois.jeu_id;