CREATE DATABASE CineCesde;
USE CineCesde;

--CREACION DE TABLAS

CREATE TABLE Clasificacion_Edad (
    ID_Clasificacion INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    Sistema NVARCHAR(3),
    EDAD NVARCHAR(20)
);

CREATE TABLE Tbl_Peliculas (
    ID_Pelicula INT IDENTITY(1,1) PRIMARY KEY,
    Titulo NVARCHAR(50) UNIQUE,
    Precio_Base DECIMAL(11,2) NOT NULL,
    Duracion_Minutos INT,
    ID_Clasificacion INT
);

ALTER TABLE Tbl_Peliculas
ADD CONSTRAINT FK_ID_Clasificacion
FOREIGN KEY (ID_Clasificacion) REFERENCES Clasificacion_Edad(ID_Clasificacion);

CREATE TABLE Tbl_Genero (
    ID_Genero INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_Genero NVARCHAR(20)
);

CREATE TABLE Tbl_Pelicula_Genero (
    ID_Pelicula INT,
    ID_Genero INT
);

ALTER TABLE Tbl_Pelicula_Genero
ADD CONSTRAINT FK_ID_Pelicula_Genero
FOREIGN KEY (ID_Pelicula) REFERENCES Tbl_Peliculas(ID_Pelicula);

ALTER TABLE Tbl_Pelicula_Genero
ADD CONSTRAINT FK_ID_Genero
FOREIGN KEY (ID_Genero) REFERENCES Tbl_Genero(ID_Genero);

CREATE TABLE Tbl_Salas (
    ID_Salas INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_Sala VARCHAR(50),
    Capacidad INT
);

CREATE TABLE Tbl_Funciones (
    ID_Funciones INT IDENTITY(1,1) PRIMARY KEY,
    ID_Pelicula INT,
    ID_Salas INT,
    Horario DATETIME DEFAULT GETDATE()
);

ALTER TABLE Tbl_Funciones
ADD CONSTRAINT FK_ID_Pelicula_Funciones
FOREIGN KEY (ID_Pelicula) REFERENCES Tbl_Peliculas(ID_Pelicula);

ALTER TABLE Tbl_Funciones
ADD CONSTRAINT FK_ID_Salas
FOREIGN KEY (ID_Salas) REFERENCES Tbl_Salas(ID_Salas);

CREATE TABLE Tbl_Clientes (
    ID_Cliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50),
    Correo VARCHAR(60) UNIQUE
);


CREATE TABLE Tbl_Tickets (
    ID_Ticket INT IDENTITY(1,1) PRIMARY KEY,
    ID_Cliente INT NOT NULL,
    ID_Funciones INT NOT NULL,
    Cantidad_Tickets INT NOT NULL,
    Precio_Total DECIMAL(11,2) NOT NULL
);

ALTER TABLE Tbl_Tickets
ADD CONSTRAINT FK_ID_Cliente_Tickets
FOREIGN KEY (ID_Cliente) REFERENCES Tbl_Clientes(ID_Cliente);

ALTER TABLE Tbl_Tickets
ADD CONSTRAINT FK_ID_Funciones_Tickets
FOREIGN KEY (ID_Funciones) REFERENCES Tbl_Funciones(ID_Funciones);