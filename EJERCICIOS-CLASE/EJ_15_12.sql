/********************************************************************************/
/*					ZONA DE COMPROBACIONES PREVIAS								*/
/********************************************************************************/
------------------------------------------------------------
-- Comprobamos si una base de datos existe antes de crearla
------------------------------------------------------------
GO
USE master;

GO
IF EXISTS(SELECT * FROM sys.databases WHERE (name='TIENDA2'))
BEGIN
   DROP DATABASE TIENDA2;
END
GO

IF NOT EXISTS(SELECT * FROM sys.databases WHERE (name='TIENDA2'))
BEGIN
	CREATE DATABASE TIENDA2;
END
GO

----------------------------------------------------------------
----------------------------------------------------------------
-- Ponemos en uso la base de datos y borramos tablas existentes
-- que pudieran llamarse como las obtenidas en el diseño
----------------------------------------------------------------
USE TIENDA2;
GO

IF OBJECT_ID('Cliente') IS NOT NULL
BEGIN
	DROP TABLE Cliente;
END;

IF OBJECT_ID('Compra') IS NOT NULL
BEGIN
	DROP TABLE Compra;
END;

if OBJECT_ID('Articulos') is not null
BEGIN
    drop table Articulos;
end;

/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/

CREATE TABLE Cliente
(
    dni varchar(9) not null primary key,
    nombre varchar(30) not null,
    fechaNAC date not null check(datediff(year, fechaNAC, getdate()) >= 18) --R6
)

CREATE TABLE Compra
(
    codART tinyint not null foreign key references Articulos(codART),
    dni varchar(9) not null foreign key references Cliente(dni),
    fechaCOMPRA date not null check(datepart() not between 7 and 9), --R4
    nUnidades int not null,
    primary key(codART, dni)
)

CREATE TABLE Articulos
(
    codART tinyint not null primary key,
    precio numeric(5, 2) not null, -- precio puede ser gratuito
    descuento numeric(3, 2) check(descuento >= 0 and descuento <= 1) , --Descuento 100% para gratis/ 20 * 0,3= 30%
    nombre varchar(100) not null check(right(nombre, 1) in ('a','e','i','o','u','A','E','I','O','U')), --R5
    tipo varchar(1) not null check(lower(tipo) in ('a','b','c') --R3
)
