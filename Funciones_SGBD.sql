 /*DE CADENAS*/
UPPER ( character_expression ), Devuelve
una expresión de caracteres con datos de caracteres en minúsculas convertidos a mayúsculas.

LOWER ( character_expression ), Devuelve una expresión de caracteres después de convertir
en minúsculas los datos de caracteres en mayúsculas.

RIGHT ( cadena , numero ), Devuelve la parte derecha de una cadena
de caracteres con el número de caracteres especificado.
    Ejemplo
    {
    SELECT RIGHT('abcdefg', 2);
    -------
    fg // gf
    }

LEN ( string_expression ), Devuelve el número de caracteres de la expresión de cadena especificada,
excluidos los espacios finales.

CONCAT ( argument1 , argument2 [ , argumentN ] ... ),Esta función devuelve una cadena resultante
de la concatenación, o la combinación, de dos o más valores de cadena de una manera integral.
    La función CONCAT requiere al menos dos argumentos y no más de 254 argumentos.
    Ejemplo
    {
    SELECT CONCAT ('Happy ', 'Birthday ', 11, '/', '25') AS Result;
    Result
    --------------------
    Happy Birthday 11/25
    }

SUBSTR == SUBSTRING ( expression , start [ , length ] ), Devuelve parte de una expresión de caracteres,
binaria, de texto o de imagen en SQL Server.

/*NUMÉRICOS*/

ABS ( numeric_expression ), Función matemática que devuelve el valor absoluto positivo de una expresión numérica específica.
(ABS cambia los valores negativos a valores positivos. ABS no tiene ningún efecto en los valores cero o positivos).
    Ejemplo
    {
    SELECT ABS(-1.0), ABS(0.0), ABS(1.0);    Result
    ---- ---- ----
    1.0  .0   1.0
    }

ROUND ( numeric_expression , length [ , function ] ), Devuelve un valor numérico,
redondeado a la longitud o precisión especificadas.
    Ejemplo
    {
    SELECT ROUND(123.9994, 3);  -- Resultado: 123.9990 (redondea a 3 decimales)
    SELECT ROUND(123.9995, 3);  -- Resultado: 124.0000 (el 5 hace que suba el anterior)
    SELECT ROUND(123.4545, 2);  -- Resultado: 123.4500 (redondea a 2 decimales)
    SELECT ROUND(150.49, 0);    -- Resultado: 150.00
    SELECT ROUND(150.75, 0);    -- Resultado: 151.00
    SELECT ROUND(748.58, -1);   -- Resultado: 750.00 (redondea a la decena más cercana)
    SELECT ROUND(748.58, -2);   -- Resultado: 700.00 (redondea a la centena más cercana)
    SELECT ROUND(748.58, -4);   -- Resultado: 0      (supera los dígitos enteros del número)
    }

TRUNCATE X

/*DE FECHA*/ FECHA EN AÑO-MES-DIA

DATEDIFF ( datepart , startdate , enddate ), Esta función devuelve el recuento (como un valor entero con firma)
de los límites datepart que se han cruzado entre los valores startdate y enddate especificados.
    Valor devuelto:
    La diferencia int entre startdate y enddate, expresada en el límite establecido por datepart.
    Ejemplo
    {
    SELECT DATEDIFF(DAY, '2026-12-01', '2026-12-15') AS DiasDiferencia;
    -- Resultado: 14
    }

MONTH ( date ), Devuelve un entero que representa la parte del mes de la fecha date especificada.

    SELECT MONTH('2026-12-04') AS Mes;
    -- Resultado: 12

    BETWEEN --- NUMNERO9S ENTEROS SOLO
