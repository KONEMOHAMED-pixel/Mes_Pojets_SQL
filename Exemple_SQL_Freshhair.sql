-- À exécuter une seule fois : créer la table
CREATE TABLE dbo.FreshAirMesures (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DateMesure DATETIME2(0) NOT NULL,
    TemperatureC DECIMAL(4,1) NOT NULL,
    HumiditePct DECIMAL(4,1) NOT NULL CHECK (HumiditePct BETWEEN 0 AND 100),
    VentilateurActif BIT NOT NULL
);
GO

-- 1. INSERT : enregistrer les mesures (0 = arrêté, 1 = en marche)
INSERT INTO dbo.FreshAirMesures
    (DateMesure, TemperatureC, HumiditePct, VentilateurActif)
VALUES
    ('2026-12-14T10:00:00', 29.5, 66.0, 0),
    ('2026-12-14T10:05:00', 29.4, 65.8, 0),
    ('2026-12-14T10:10:00', 29.3, 65.7, 1),
    ('2026-12-14T10:15:00', 29.1, 65.5, 1);
GO

-- 2. SELECT : lire les relevés du plus récent au plus ancien
SELECT DateMesure, TemperatureC, HumiditePct, VentilateurActif
FROM dbo.FreshAirMesures
ORDER BY DateMesure DESC;
GO

-- 3. SELECT + GROUP BY : comparer les températures moyennes
SELECT CASE WHEN VentilateurActif = 1 THEN N'En marche'
            ELSE N'À l’arrêt' END AS EtatVentilateur,
       COUNT(*) AS NombreReleves,
       CAST(AVG(TemperatureC) AS DECIMAL(4,2)) AS TemperatureMoyenneC
FROM dbo.FreshAirMesures
GROUP BY VentilateurActif;
GO