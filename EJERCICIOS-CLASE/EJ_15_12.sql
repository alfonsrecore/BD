/********************************************************************************/
/*					ZONA DE COMPROBACIONES PREVIAS								*/
/********************************************************************************/
------------------------------------------------------------
-- Comprobamos si una base de datos existe antes de crearla
------------------------------------------------------------
GO
USE master;

GO
IF EXISTS(SELECT * FROM sys.databases WHERE (name='TIENDA'))
BEGIN
   DROP DATABASE TIENDA;
END
GO

IF NOT EXISTS(SELECT * FROM sys.databases WHERE (name='TIENDA'))
BEGIN
	CREATE DATABASE TIENDA;
END
GO

----------------------------------------------------------------
----------------------------------------------------------------
-- Ponemos en uso la base de datos y borramos tablas existentes
-- que pudieran llamarse como las obtenidas en el diseño
----------------------------------------------------------------
USE TIENDA;
GO

IF OBJECT_ID('Compra') IS NOT NULL
BEGIN
	DROP TABLE Compra;
END;

IF OBJECT_ID('Cliente') IS NOT NULL
BEGIN
	DROP TABLE Cliente ;
END;

if OBJECT_ID('Articulo') is not null
BEGIN
    drop table Articulo;
end;

/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/

CREATE TABLE Cliente
(
    ID varchar(8) not null primary key check(LEN(ID) = 8),
    nombre varchar(30) not null,
    fechaNAC date not null check((fechaNAC < getdate()) and (YEAR(fechaNAC) <> 1980)) --R1
)

CREATE TABLE Articulo
(
    codA tinyint not null primary key,
    precio numeric(5,2) not null default 50.00 check((precio >= 0) and (precio <= 200.00)), --R3
    IVA tinyint not null check(IVA >= 0),
    descuento numeric(4,3) not null check((descuento >= 0) and (descuento <= 1)), --Guardado como % para * ya
    nombre varchar(20) not null,
    check(precio * descuento <= 200.00)

)

CREATE TABLE Compra
(
    codA tinyint not null foreign key references Articulo(codA),
    ID varchar(8) not null foreign key references Cliente(ID),
    fechaV date not null check(fechaV = getdate()),
    fechaDEV date not null,
    check(DATEDIFF(day, fechaV, fechaDEV) between 0 and 7), --R2
    check(MONTH(fechaDEV) = MONTH(fechaV)), --R4
    primary key(codA, ID)
)
