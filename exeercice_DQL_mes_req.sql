/* 1 . Récupérer  les noms des employés : 
*/
SELECT ep.Employee_Num_E, e.name, 
/*On utilise un agréga : un calcul : 
*/
COUNT(*) AS number_project
--On récupère Employee_Num_E dans la table Employee_Project : 
FROM Employee_Project ep
/* Utiliser un INNER JOIN car on veut filtrer on ne garde pas tous les employés
mais seulement ceux ayants plusieurs projets. */
INNER JOIN Employee e
ON e.Num_E = ep.Employee_Num_E
--Regrouper en fonction des employés car on affiche le nombre de projet par employee
GROUP BY ep.Employee_Num_E, e.name 
/*Utiiser HAVING après les clculs pour vérifier que les employés choisi 
ont au-moins 2 projets : */
HAVING COUNT(*)>=2; 
GO

--Teste du mode SQLCMD :
:setvar MinProjets "2"
SELECT $(MinProjets) AS ValeurTest;
GO