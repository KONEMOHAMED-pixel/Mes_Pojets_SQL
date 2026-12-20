--Modifier Num_E pour KONE MOHAMED dans la table Employee :
UPDATE Employee 
SET Num_E = 106, Position='Developper', Department_Num_S=1
WHERE Num_E=5;
GO

--Ajouter les données de KONE MOHAMED dans Employee_Project : 
INSERT INTO Employee_Project VALUES
(106, 201, N'Développeur Full Stack');
GO