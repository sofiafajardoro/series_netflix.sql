-- Actividad 5 - SQL
-- Alumna: Sofía Fajardo Rodríguez

-- Creación de tabla
DROP TABLE IF EXISTS serie_netflix;

CREATE TABLE serie_netflix (
    nombre VARCHAR NOT NULL,
    temporadas INTEGER,
    genero VARCHAR(50),
    anio_estreno INTEGER,
    PRIMARY KEY (nombre)
);

-- Inserción de datos
INSERT INTO serie_netflix (nombre, temporadas, genero, anio_estreno) VALUES
('Black Mirror', 5, 'Ciencia ficción', 2011),
('Breaking Bad', 5, 'Drama', 2008),
('Stranger Things', 4, 'Ciencia ficción', 2016),
('The Crown', 6, 'Drama histórico', 2016),
('Friends', 10, 'Comedia', 1994),
('Dark', 3, 'Ciencia ficción', 2017),
('The Office', 9, 'Comedia', 2005),
('Sherlock', 4, 'Drama', 2010),
('Narcos', 3, 'Crimen', 2015),
('Lost', 6, 'Drama', 2004);

-- 2. Series con más de 3 temporadas ordenadas por año descendente
SELECT *
FROM serie_netflix
WHERE temporadas > 3
ORDER BY anio_estreno DESC;

-- 3. Año de la serie más antigua
SELECT MIN(anio_estreno) AS serie_mas_antigua
FROM serie_netflix;

-- 4. Año de la serie más nueva
SELECT MAX(anio_estreno) AS serie_mas_nueva
FROM serie_netflix;

-- 5. Promedio de año de estreno
SELECT AVG(anio_estreno) AS promedio_anio
FROM serie_netflix;

-- 6. Promedio de temporadas
SELECT AVG(temporadas) AS promedio_temporadas
FROM serie_netflix;

-- 7. Series con 1,2,4,5 o 7 temporadas
SELECT *
FROM serie_netflix
WHERE temporadas IN (1,2,4,5,7);

-- 8. Series que NO tengan esas temporadas
SELECT *
FROM serie_netflix
WHERE temporadas NOT IN (1,2,4,5,7);

-- 9. Borrar series con estreno superior a 2010
DELETE FROM serie_netflix
WHERE anio_estreno > 2010;

-- 10. Reinserción (volver a ejecutar los INSERT)

-- 11. Agregar Doctor House
INSERT INTO serie_netflix VALUES
('Doctor House', 8, 'Drama Médico', 2004);

-- 12. Series entre 2005 y 2020
SELECT *
FROM serie_netflix
WHERE anio_estreno BETWEEN 2005 AND 2020;

-- 13. Series que comiencen con B o terminen en e
SELECT *
FROM serie_netflix
WHERE nombre ILIKE 'B%' OR nombre ILIKE '%e';

-- 14. Series donde (año + temporadas) > 2010
SELECT *
FROM serie_netflix
WHERE anio_estreno + temporadas > 2010;
