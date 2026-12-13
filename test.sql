USE zoodb; -- zoodb gets replaced with your own database name

SELECT animal_id, name, mass, status
FROM animal
WHERE status = 'Healthy';

SELECT status, COUNT(*) AS total
FROM animal
GROUP BY status;

SELECT a.name AS animal_name, s.common_name, s.species_name
FROM animal a
JOIN species s
ON a.species_id = s.species_id;

SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, c.email, m.membership_id, m.status
FROM customer c
JOIN membership m
ON c.customer_id = m.customer_id;


-- To clear the tables
DROP TABLE IF EXISTS Animal;
DROP TABLE IF EXISTS Vet;
DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS specieshabitat;
DROP TABLE IF EXISTS species;
DROP TABLE IF EXISTS genus;
DROP TABLE IF EXISTS habitat;
