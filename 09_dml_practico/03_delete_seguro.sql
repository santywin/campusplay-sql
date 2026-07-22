-- ============================================================================
-- CAMPUSPLAY SQL - DELETE SEGURO
-- Archivo: 03_delete_seguro.sql
--
-- OBJETIVO:
-- Aprender a eliminar registros sin borrar información por accidente.
--
-- REGLA DE SEGURIDAD:
-- Antes de un DELETE, ejecute un SELECT con la misma condición WHERE.
--
-- ANTES DE EJECUTAR:
-- Ejecute los archivos 00, 01 y 02 de esta carpeta.
-- ============================================================================


-- --------------------------------------------------------------------------
-- EJEMPLO 1: COMPROBAR QUÉ REGISTRO SERÁ ELIMINADO
-- --------------------------------------------------------------------------

SELECT *
FROM clubes
WHERE nombre = 'Club de Ajedrez';

-- Si aparece exactamente el registro esperado, podemos continuar.


-- --------------------------------------------------------------------------
-- EJEMPLO 2: ELIMINAR UN REGISTRO ESPECÍFICO
-- --------------------------------------------------------------------------

DELETE FROM clubes
WHERE nombre = 'Club de Ajedrez'
RETURNING *;

-- RETURNING muestra la fila eliminada.
-- Después de ejecutarse, ese registro ya no estará en la tabla.


-- --------------------------------------------------------------------------
-- EJEMPLO 3: PROBAR UN DELETE DENTRO DE UNA TRANSACCIÓN
-- --------------------------------------------------------------------------

-- BEGIN inicia una transacción.
-- Los cambios realizados todavía no serán permanentes.
BEGIN;

-- Esta sentencia elimina temporalmente todos los clubes tecnológicos.
DELETE FROM clubes
WHERE tipo = 'Tecnológico'
RETURNING *;

-- Mientras la transacción está abierta, podemos observar el resultado.
SELECT *
FROM clubes
ORDER BY id_club;

-- ROLLBACK deshace todos los cambios realizados desde BEGIN.
ROLLBACK;


-- --------------------------------------------------------------------------
-- COMPROBACIÓN DESPUÉS DEL ROLLBACK
-- --------------------------------------------------------------------------

-- Los clubes tecnológicos deben volver a aparecer.
SELECT *
FROM clubes
ORDER BY id_club;


-- ADVERTENCIA:
-- DELETE FROM clubes;
-- eliminaría todos los registros de la tabla.
-- Nunca ejecute un DELETE sin WHERE, salvo que sea una decisión intencional.
