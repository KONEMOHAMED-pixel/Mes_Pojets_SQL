SELECT
COUNT(DISTINCT c.CustomerID)
AS number_customers,
a.agency_id, 
a.agency_name,
SUM(r.total_paid)
AS revenue,
FROM AGENCY a
INNER JOIN CAR c
ON a.agency_id=c.agency_id
INNER JOIN RENTAL r
ON r.car_id = c.car_id
GROUP BY a.agency_id,
a.agency_name
HAVING 
SUM(r.total_paid)>800
ORDER BY 
revenue DESC, 
a.agency_id ASC;
