-- ============================================================================
-- CAMPUSPLAY SQL - UPDATE BÁSICO
-- Archivo: 02_update_basico.sql
--
-- OBJETIVO:
-- Aprender a modificar registros existentes de forma controlada.
--
-- REGLA DE SEGURIDAD:
-- Antes de ejecutar un UPDATE, pruebe la condición WHERE mediante un SELECT.
-- Si el SELECT muestra más registros de los esperados, no ejecute el UPDATE.
--
-- ANTES DE EJECUTAR:
-- Ejecute 00_preparar_laboratorio.sql y 01_insert_basico.sql.
-- ============================================================================


-- --------------------------------------------------------------------------
-- EJEMPLO 1: REVISAR EL REGISTRO ANTES DE ACTUALIZAR
-- --------------------------------------------------------------------------

-- Este SELECT utiliza exactamente la condición que usaremos en el UPDATE.
SELECT *
FROM clubes
WHERE nombre = 'Club SQL';


-- --------------------------------------------------------------------------
-- EJEMPLO 2: MODIFICAR UNA COLUMNA DE UN REGISTRO
-- --------------------------------------------------------------------------

-- SET indica el nuevo valor.
-- WHERE limita el cambio únicamente al registro llamado Club SQL.
UPDATE clubes
SET tipo = 'Tecnológico'
WHERE nombre = 'Club SQL'
RETURNING *;


-- --------------------------------------------------------------------------
-- EJEMPLO 3: MODIFICAR VARIAS COLUMNAS
-- --------------------------------------------------------------------------

-- Las columnas que se modifican se separan mediante comas.
UPDATE clubes
SET
    activo = FALSE,
    fecha_creacion = CURRENT_DATE
WHERE nombre = 'Club de Ajedrez'
RETURNING *;


-- --------------------------------------------------------------------------
-- EJEMPLO 4: ACTUALIZAR VARIOS REGISTROS
-- --------------------------------------------------------------------------

-- Esta condición puede coincidir con varios clubes.
-- Todos los clubes de tipo Académico quedarán activos.
UPDATE clubes
SET activo = TRUE
WHERE tipo = 'Académico'
RETURNING *;


-- --------------------------------------------------------------------------
-- VERIFICACIÓN FINAL
-- --------------------------------------------------------------------------

SELECT *
FROM clubes
ORDER BY id_club;


-- ADVERTENCIA:
-- Un UPDATE sin WHERE modifica todas las filas de la tabla.
-- Ejemplo peligroso:
--
-- UPDATE clubes SET activo = FALSE;
--
-- No ejecute esa sentencia durante esta práctica.
