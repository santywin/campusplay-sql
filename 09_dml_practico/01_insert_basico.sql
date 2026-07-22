-- ============================================================================
-- CAMPUSPLAY SQL - INSERT BÁSICO
-- Archivo: 01_insert_basico.sql
--
-- OBJETIVO:
-- Aprender a agregar uno o varios registros a una tabla.
--
-- ANTES DE EJECUTAR:
-- Ejecute primero 00_preparar_laboratorio.sql.
--
-- CONCEPTOS IMPORTANTES:
-- - INSERT INTO: indica la tabla donde se guardará la información.
-- - Lista de columnas: indica en qué campos se colocarán los valores.
-- - VALUES: contiene los datos que serán insertados.
-- - RETURNING: muestra inmediatamente el registro creado.
-- ============================================================================


-- --------------------------------------------------------------------------
-- EJEMPLO 1: INSERTAR UN SOLO REGISTRO
-- --------------------------------------------------------------------------

-- Es una buena práctica escribir las columnas de manera explícita.
-- Así sabemos exactamente en qué campo se guardará cada valor.
INSERT INTO clubes (nombre, tipo)
VALUES ('Club SQL', 'Académico')
RETURNING *;

-- RETURNING * es una característica de PostgreSQL.
-- Permite ver el registro recién insertado sin ejecutar otro SELECT.


-- --------------------------------------------------------------------------
-- EJEMPLO 2: INSERTAR VARIOS REGISTROS EN UNA SOLA SENTENCIA
-- --------------------------------------------------------------------------

-- Cada grupo de paréntesis representa una nueva fila.
-- En este caso también indicamos el valor de la columna activo.
INSERT INTO clubes (nombre, tipo, activo) VALUES
('Club de Inteligencia Artificial', 'Tecnológico', TRUE),
('Club de Ajedrez', 'Deportivo', TRUE)
RETURNING *;


-- --------------------------------------------------------------------------
-- EJEMPLO 3: VERIFICAR LOS RESULTADOS
-- --------------------------------------------------------------------------

-- Esta consulta muestra todos los clubes existentes.
SELECT
    id_club,
    nombre,
    tipo,
    fecha_creacion,
    activo
FROM clubes
ORDER BY id_club;


-- RESULTADO ESPERADO:
-- Deben aparecer los tres clubes iniciales y los tres clubes insertados aquí.
--
-- PREGUNTA PARA LA CLASE:
-- ¿Qué ocurriría si intentamos insertar nuevamente un club con el mismo nombre?
-- La restricción UNIQUE impediría el registro duplicado.
