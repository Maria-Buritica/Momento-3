--INSERCION DE DATOS

INSERT INTO Clasificacion_Edad (Sistema, EDAD) VALUES
('G', 'Todas las edades'),
('PG', 'Mayores de 13'),
('R', 'Adultos');

SELECT * FROM Clasificacion_Edad

INSERT INTO Tbl_Peliculas (Titulo, Precio_Base, Duracion_Minutos, ID_Clasificacion) VALUES
('White Chicks', 8000.00, 109, 2),
('Amelie', 14000.00, 77, 2),
('Pinocho', 15000.00, 90, 1),
('La Odisea', 13000.00, 116, 2),
('Scream 7', 12000.00, 115, 3);

INSERT INTO Tbl_Genero (Nombre_Genero) VALUES
('Fantasia'),
('Animacion'),
('Aventura'),
('Thriller'),
('Comedia'),
('Terror'),
('Suspenso');

SELECT * FROM Tbl_Peliculas
SELECT * FROM Tbl_Genero
INSERT INTO Tbl_Pelicula_Genero (ID_Pelicula, ID_Genero) VALUES
(1, 5),
(2, 1),
(3, 2),
(4, 3),
(5, 6);

INSERT INTO Tbl_Salas (Nombre_Sala, Capacidad) VALUES
('Familiar', 80),
('Mundo Max', 72),
('Gran Pantanlla', 68),
('Pixel Movie', 54),
('Cinevision', 48),
('CineMax', 40);

SELECT * FROM Tbl_Salas
INSERT INTO Tbl_Funciones (ID_Pelicula, ID_Salas, Horario) VALUES
(1, 1, '2026-05-02 09:00:00'),
(2, 2, '2026-05-02 16:00:00'),
(3, 3, '2026-05-03 11:00:00'),
(4, 4, '2026-05-03 16:00:00'),
(5, 5, '2026-05-04 16:00:00');

INSERT INTO Tbl_Clientes (Nombre, Correo) VALUES
('Matias', 'mati@gmail.com'),
('Mariana', 'mari@hotmail.com'),
('Sara', 'sara11@gmail.com'),
('Mario', 'mario42@gmail.com'),
('Gabriela', 'gaby5@hotmail.com'),
('Maria', 'mary3@hotmail.com'),
('Jose', 'jose11@gmail.com'),
('David', 'david@hotmail.com');