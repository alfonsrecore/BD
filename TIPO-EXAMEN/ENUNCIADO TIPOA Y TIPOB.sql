TIPO A
Estudiante(|dni| PK, nombr, beca, apellido)
Materia(-|codigoM| PK-, nombre, dificultad, precio, creditos, precioCreditos)
Estudia(-|dni, codigoM| PK-, nConvocatorias, nota)

--D(beca)= {'s', 'SI, 'n', 'NO'}
--d(nConvocatorias) = {1 a 4}
--D(difucultad) = {F |(acil)|, M |(edio)| , D |(ificil)|}

Rewstricciones a y b:
--a El nombre de un estudiante tiene que empezar por la misma letra por la que termina su apellido.
--a Inicialmente toda materia tiene 4 nConvocatoria
--a Un alumno está Aprobado si su nota es 5 o más y no ha agotado las convocatorias.
--a El precio de una materia no puede superar el 17,5% del precio total de los creditos.

--b El nombre de un usuario se almacenará en MAYÚSCULA
--b Una sala solo puede ser usada en días pares
--b Un recurso puede ser de los tipos indicados pero no puede ser de tipo REVISTA
--b El descuento en el abono de un usuario no puede ser inferior al 5,5% del precio de su cuota.
Usuario (dni, nombre, apellido, precioCuota, descuento)
Recurso (codR, fechaA, tipo)
Usa (dni, codR, fechaUso, horas, CodigoS)
SalaVisualizar (codigoS, Nombre, m2)
