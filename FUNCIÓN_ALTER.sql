ALTER TABLE:
Modifica una definición de tabla mediante la alteración, adición o retirada de columnas y restricciones.
ALTER TABLE también reasigna y vuelve a generar particiones, o deshabilita y habilita restricciones y desencadenadores.

Sintaxis{ALTER TABLE "X" -> ADD COLUMN/CONSTRAINT; DROP COLUMN; ALTER COLUMN;
([PARA RESTRICCIONES HAY QUE SABER SU CONSTRAINT AUTO O GENEREADA])
ADD[Añade linea que escribamos (nombre varchar()....)
DROP[Borra elemento/atb/funcion que especifiquemos)
"ALTER TABLE Clientes DROP Email"

Alter column[Cambiar el Tdato/ tamaño o si permite nulos]
Alter CONSTRAINT

{
ALTER TABLE { database_name.schema_name.table_name | schema_name.table_name | table_name }
---- 1. Solo el nombre (asumiendo BD actual y esquema dbo)
ALTER TABLE Clientes ADD Email VARCHAR(150);
