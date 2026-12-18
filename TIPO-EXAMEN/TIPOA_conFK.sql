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

if OBJECT_ID('Estudia') is not null
BEGIN
    drop table Estudia;
end;

IF OBJECT_ID('Alumno') IS NOT NULL
BEGIN
	DROP TABLE Alumno;
END;

IF OBJECT_ID('Materia') IS NOT NULL
BEGIN
	DROP TABLE Materia;
END;


/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/
--a El nombre de un estudiante tiene que empezar por la misma letra por la que termina su apellido.
--a Inicialmente toda materia tiene 4 nConvocatoria
--a Un alumno está Aprobado si su nota es 5 o más y no ha agotado las convocatorias.
--a El precio de una materia no puede superar el 17,5% del precio total de los creditos.

--D(beca)= {'s', 'SI, 'n', 'NO'}
--d(nConvocatorias) = {1 a 4}
--D(difucultad) = {F |(acil)|, M |(edio)| , D |(ificil)|}
create table Estudiante
(
    dni varchar(9) not null primary key check( (len(dni) = 9) and (right(dni, 1) between 'a' and 'z') ),
    nombre varchar(20) not null,
    apellido varchar(20) not null,
    beca varchar(2) not null check(beca in 's', 'SI', 'n', 'NO'),
    check(left(nombre, 1) = right(apellido, 1))
)

create table Materia
(
    codigoM tinyint not null primary KEY check(codigoM > 0),
    nombre varchar(20) not null,
    dificultad varchar(1) not null check(dificultad in 'F', 'M', 'D'),
    precio numeric(5, 2) not null check((precio > 0)),
    creditos tinyint(2) not null check(creditos > 0),
    precioCreditos numeric(5, 2) check(precioCreditos > 0),
    check(precio < (0.175 * precioCreditos))
)

create table Estudia
(
    dni varchar(9) not null foreign key references Estudiante(dni) check( (len(dni) = 9) and (right(dni, 1) between 'a' and 'z') ),
    codigoM tinyint not null foreign key references Materia(codigoM) check(codigoM > 0),
    nConvocatoria tinyint(1) not null default 4 check(nConvocatoria between 1 and 4),
    nota tinyint(2) null check(nota between 1 and 10),
    aprobado varchar(2) null check(lower(aprobado) in 'aprobado', 'no aprobado'),
    check((nota > 5) and (nConvocatorias < 4) then aprobado = 'Aprobado'),
    primary key(dni, codigoM)
)
