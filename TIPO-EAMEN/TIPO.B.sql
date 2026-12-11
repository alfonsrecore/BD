/********************************************************************************/
/*					ZONA DE COMPROBACIONES PREVIAS								*/
/********************************************************************************/
------------------------------------------------------------
-- Comprobamos si una base de datos existe antes de crearla
------------------------------------------------------------
GO
USE master;

GO
IF EXISTS(SELECT * FROM sys.databases WHERE (name='CINE'))
BEGIN
   DROP DATABASE CINE;
END
GO

IF NOT EXISTS(SELECT * FROM sys.databases WHERE (name='CINE'))
BEGIN
	CREATE DATABASE CINE;
END
GO

----------------------------------------------------------------
----------------------------------------------------------------
-- Ponemos en uso la base de datos y borramos tablas existentes
-- que pudieran llamarse como las obtenidas en el diseño
----------------------------------------------------------------
USE CINE;
GO

IF OBJECT_ID('Usuario') IS NOT NULL
BEGIN
	DROP TABLE Usuario;
END;

IF OBJECT_ID('Recurso') IS NOT NULL
BEGIN
	DROP TABLE Recurso;
END;

if OBJECT_ID('Usa') is not null
BEGIN
    drop table Usa;
end;

if OBJECT_ID('SalaVisualizar') is not null
BEGIN
    drop table SalaVisualizar;
end;


/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/

create table Usuario
(
    dni varchar(9) not null primary key,
    nombre varchar (100) not null check(nombre = upper(nombre)), --R1
    apellido varchar (100) not null,
    precioCuota numeric(5, 2) not null,
    descuento numeric(5, 2) not null,
    Check( (precioCuota * (descuento / 100)) >= (precioCuota * 0.055) )

)

create table Recurso
(
    codR tinyint not null primary key,
    fechaAdq date not null,
    tipo varchar(100) not null check(tipo in ('cd', 'publicación', 'peliculas')) --R3

)

create table Usa
(
    dni varchar(9) not null,
    codR tinyint not null,
    fechaUSO date not null check(DAY(fechaUSO) = (DAY(fechaUSO) / 2) * 2)), --DAY devuelve int sin decimales por lo que la condicion solo se cumpliria en numero pares.
    horas numeric(3, 2) check((horas >= 1) and (horas <= 3)),
    codigoS tinyint,
    primary key(dni, codR)
)

create table SalaVisualizar
(
    codigoS tinyint not null primary key,
    nombre varchar(100),
    m2 numeric(4, 2) check((m2 >= 10) and (m2 <= 20))
)
