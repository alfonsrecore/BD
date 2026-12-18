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

if OBJECT_ID('Usa') is not null
BEGIN
    drop table Usa;
end;

IF OBJECT_ID('Usuario') IS NOT NULL
BEGIN
	DROP TABLE Usuario;
END;

IF OBJECT_ID('Recurso') IS NOT NULL
BEGIN
	DROP TABLE Recurso;
END;


if OBJECT_ID('SalaVisualizar') is not null
BEGIN
    drop table SalaVisualizar;
end;


/********************************************************************************/
/*						ZONA DE CREACION Y MODIFICACION DE TABLAS				*/
/********************************************************************************/

create table Usuario
(
    dni varchar(9) not null primary key check((len(dni) = 9) and (Lower(right(dni, 1)) between 'a' and 'z')),
    nombre varchar(100) not null check(nombre = upper(nombre)), -- nombre = .. uso del operador de asignacion
    apellido varchar (100) not null,
    precioCuota numeric(5, 2) not null check(precioCuota > 0),
    descuento numeric(4, 3) not null check( descuento >= 0 ),
    check(descuento >= (precioCuota * 0.055)) --R4 (Descuento superior al 5,5% de la cuota)
);

create table Recurso
(
    codR tinyint not null primary key check(codR > 0),
    fechaAdq date not null check(fechaAdq <= getdate()),
    tipo varchar(100) not null check(tipo in ('cd', 'publicación', 'peliculas')) --R3
);

create table SalaVisualizar
(
    codigoS tinyint not null primary key,
    nombre varchar(100) not null,
    m2 numeric(4, 2) check((m2 >= 10) and (m2 <= 20))
);

create table Usa
(
    dni varchar(9) not null foreign key references Usuario(dni) on delete cascade on update cascade, --NO HACE FALTA FOREING KEY SOLO REFERENCES
   -- check((len(dni) = 9) and ( Lower(right(dni, 1)) between 'a' and 'z')),
    codR tinyint not null foreign key references Recurso(codR) on delete cascade on update cascade,
    fechaUSO date not null check((fechaUSO = getdate()) and (day(fechaUSO) % 2 = 0) ), --R2
    horas numeric(3, 2) check((horas >= 1) and (horas <= 3)),
    codigoS tinyint not null foreign key references SalaVisualizar(codigoS) on delete cascade on update cascade,
--FOREING KEY SE PUEDE USAR EN TABLA O EN COLUMNA Y SE EXPRESA QUE ATB FUNCIONAN COMO TAL:
--ESCRIBIR LO QUE PASA EN BORRADO/ACTUALIZADO
FOREIGN KEY
primary key(dni, codR)

)
