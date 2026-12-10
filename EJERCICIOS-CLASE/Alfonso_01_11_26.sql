/********************************************************************************/
/*					ZONA DE COMPROBACIONES PREVIAS								*/
/********************************************************************************/
------------------------------------------------------------
-- Comprobamos si una base de datos existe antes de crearla
------------------------------------------------------------
GO
USE master;

GO
IF EXISTS(SELECT * FROM sys.databases WHERE (name='IES'))
BEGIN
   DROP DATABASE IES;
END
GO

IF NOT EXISTS(SELECT * FROM sys.databases WHERE (name='IES'))
BEGIN
	CREATE DATABASE IES;
END
GO

----------------------------------------------------------------
----------------------------------------------------------------
-- Ponemos en uso la base de datos y borramos tablas existentes
-- que pudieran llamarse como las obtenidas en el diseño
----------------------------------------------------------------
USE IES;
GO

IF OBJECT_ID('Asignatura') IS NOT NULL
BEGIN
	DROP TABLE Asignatura;
END;

IF OBJECT_ID('Alumno') IS NOT NULL
BEGIN
	DROP TABLE Alumno;
END;

if OBJECT_ID('Matriculado') is not null
BEGIN
    drop table Matriculado;
end;

/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/

CREATE TABLE Asignatura
(
	codAS tinyint not null primary key,
	nombre varchar(100) not null,
	CT tinyint NULL, --CT<=CP
	CP tinyint NULL,
	CURSO tinyint NULL --tinyint {0-255} --Curso > 0
)

CREATE TABLE Alumno
(
	DNI char(9) not null primary key,
	nombre varchar(100) not null,
	EDAD tinyint not null,
	FechaNac date not null CHECK(FechaNac <= CAST(GETDATE() AS DATE)) --funcion GETDATE()
)

CREATE TABLE Matriculado
(
    codAS tinyint not null foreign key references Asignatura(codAS),
    DNI char(9) not null foreing key references Alumno(DNI),
    FechaMat date not null,
    nota tinyint null, --nota >= 1

    constraint pk_matriculado primary key(codAS, DNI)
)
