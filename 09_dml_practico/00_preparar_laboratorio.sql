-- ============================================================================
-- CAMPUSPLAY SQL - LABORATORIO DML
-- Archivo: 00_preparar_laboratorio.sql
--
-- OBJETIVO:
-- Crear una tabla pequeña e independiente para practicar INSERT, UPDATE y
-- DELETE sin modificar las tablas principales del proyecto CampusPlay.
--
-- CÓMO USAR ESTE ARCHIVO:
-- 1. Abra Supabase.
-- 2. Ingrese a SQL Editor.
-- 3. Copie todo este archivo.
-- 4. Ejecútelo una sola vez antes de comenzar las prácticas.
--
-- QUÉ APRENDEREMOS:
-- - CREATE TABLE
-- - PRIMARY KEY
-- - UNIQUE
-- - DEFAULT
-- - TRUNCATE TABLE
-- - INSERT
-- - SELECT
-- ============================================================================


-- CREATE TABLE IF NOT EXISTS crea la tabla solamente si todavía no existe.
-- Esto evita un error cuando el archivo se ejecuta más de una vez.
CREATE TABLE IF NOT EXISTS clubes (

    -- SERIAL crea un número entero autoincremental.
    -- PRIMARY KEY identifica de manera única cada registro.
    id_club SERIAL PRIMARY KEY,

    -- NOT NULL obliga a ingresar un nombre.
    -- UNIQUE evita registrar dos clubes con el mismo nombre.
    nombre VARCHAR(100) NOT NULL UNIQUE,

    -- Guardará valores como: Académico, Tecnológico o Deportivo.
    tipo VARCHAR(50) NOT NULL,

    -- Si no se ingresa una fecha, PostgreSQL utilizará la fecha actual.
    fecha_creacion DATE DEFAULT CURRENT_DATE,

    -- Si no se especifica el estado, el club quedará activo.
    activo BOOLEAN DEFAULT TRUE
);


-- TRUNCATE elimina todos los registros de la tabla.
-- RESTART IDENTITY hace que el contador SERIAL vuelva a comenzar desde 1.
--
-- IMPORTANTE:
-- Este comando borra los datos de la tabla clubes. En este laboratorio es
-- seguro porque la tabla fue creada únicamente para practicar.
TRUNCATE TABLE clubes RESTART IDENTITY;


-- INSERT INTO agrega nuevos registros.
-- No indicamos fecha_creacion ni activo porque usarán sus valores DEFAULT.
INSERT INTO clubes (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');


-- SELECT permite comprobar que la preparación se realizó correctamente.
-- ORDER BY organiza los resultados por identificador.
SELECT *
FROM clubes
ORDER BY id_club;


-- RESULTADO ESPERADO:
-- Deben aparecer tres clubes con identificadores 1, 2 y 3.
