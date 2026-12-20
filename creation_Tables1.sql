/* Créer la table Agency
*/

CREATE TABLE Agency  (
	agency_id INT IDENTITY(1,1),
	agency_name VARCHAR(255),
	city VARCHAR(50),
	country VARCHAR(255),
	opening_date DATE,
	parent_id INT
);
GO

--1. Insérer le siège : il n'y a pas d'agence parente.
INSERT INTO Agency(agency_name,city,
country, opening_date, parent_id)
VALUES('Autoloc - Siege', 'Abidjan','Cote d''Ivoire','19980115', NULL);
GO

--2. 
