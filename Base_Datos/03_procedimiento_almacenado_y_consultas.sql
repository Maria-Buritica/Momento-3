--PROCEDIMIENTO ALMACENADO
ALTER PROCEDURE usp_Registrar_Compra
    @ID_Cliente INT,
    @ID_Funciones INT,
    @Cantidad_Tickets INT,
    @Precio_Total DECIMAL(11,2)
AS
BEGIN
    INSERT INTO Tbl_Tickets (ID_Cliente, ID_Funciones,Cantidad_Tickets,Precio_Total)
    VALUES (@ID_Cliente,@ID_Funciones,@Cantidad_Tickets,@Precio_Total);
END;

--PRUEBA PROCEDIMIENTO ALMACENADO
SELECT*FROM Tbl_Clientes
SELECT*FROM Tbl_Funciones
SELECT*FROM Tbl_Peliculas

EXEC usp_Registrar_Compra 1, 1, 2, 16000.00;
EXEC usp_Registrar_Compra 2, 2, 1, 14000.00;
EXEC usp_Registrar_Compra 3, 5, 3, 36000.00;

SELECT * FROM Tbl_Tickets;


--UPDATE - Simula que se vendieron 2 tickets en la sala Familiar.
UPDATE Tbl_Salas
SET Capacidad = Capacidad - 2
WHERE ID_Salas = 1;

SELECT * FROM Tbl_Salas;

--DELETE - Elimina el cliente con ID = 4
SELECT * FROM Tbl_Clientes

DELETE FROM Tbl_Clientes WHERE ID_Cliente = 4;


--COUNT Y GROUP BY - Cuenta cuantas peliculas hay por genero.

SELECT * FROM Tbl_Pelicula_Genero
SELECT ID_Genero,COUNT(ID_Pelicula) AS Total_Peliculas
FROM Tbl_Pelicula_Genero
GROUP BY ID_Genero;

--SUM Calcula la capacidad total de todas las salas.
 

SELECT
    SUM(Capacidad) AS Capacidad_Total
FROM Tbl_Salas;

--INNER JOIN - Muestra informacion de pelicula, funcion y sala.
--LEFT(IZQUIERDA) RIGHT(DERECHA)
 
SELECT
    Peli.Titulo AS [Titulo de la Pelicula],
    Fun.Horario AS [Horario],
    Sala.Nombre_Sala AS [Nombre de la Sala],
    Sala.Capacidad AS [Capacidad de la Sala]
FROM Tbl_Peliculas Peli
INNER JOIN Tbl_Funciones Fun
    ON Peli.ID_Pelicula = Fun.ID_Pelicula
INNER JOIN Tbl_Salas Sala
    ON Fun.ID_Salas = Sala.ID_Salas;

--VERIFICACION FINAL 

SELECT * FROM Clasificacion_Edad;
SELECT * FROM Tbl_Peliculas;
SELECT * FROM Tbl_Genero;
SELECT * FROM Tbl_Pelicula_Genero;
SELECT * FROM Tbl_Salas;
SELECT * FROM Tbl_Funciones;
SELECT * FROM Tbl_Clientes;
SELECT * FROM Tbl_Tickets;