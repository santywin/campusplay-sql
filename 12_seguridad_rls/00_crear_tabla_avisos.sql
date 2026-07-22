-- ============================================================================
-- CAMPUSPLAY SQL - PREPARACIÓN DEL LABORATORIO RLS
-- Archivo: 00_crear_tabla_avisos.sql
--
-- OBJETIVO:
-- Crear una tabla sencilla para demostrar cómo diferentes roles pueden ver
-- distintas filas de la misma tabla.
--
-- RLS significa Row Level Security o seguridad a nivel de fila.
--
-- EJEMPLO:
-- - El usuario público verá únicamente avisos publicados.
-- - El usuario autenticado podrá ver avisos publicados y privados.
-- ============================================================================


-- Eliminar una versión anterior para comenzar desde cero.
DROP TABLE IF EXISTS avisos_rls;


-- Crear la tabla de avisos.
CREATE TABLE avisos_rls (

    -- Identificador autoincremental.
    id_aviso SERIAL PRIMARY KEY,

    -- Título obligatorio.
    titulo VARCHAR(120) NOT NULL,

    -- Contenido obligatorio.
    contenido TEXT NOT NULL,

    -- Indica si el aviso puede ser visto por el público.
    publicado BOOLEAN NOT NULL DEFAULT FALSE,

    -- Fecha y hora automática.
    fecha_creacion TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- Insertar avisos públicos y privados.
INSERT INTO avisos_rls (
    titulo,
    contenido,
    publicado
)
VALUES
(
    'Inicio de clases',
    'Las clases comienzan el lunes.',
    TRUE
),
(
    'Mantenimiento interno',
    'Aviso visible únicamente para usuarios autenticados.',
    FALSE
),
(
    'Jornada académica',
    'Inscripciones abiertas.',
    TRUE
);


-- --------------------------------------------------------------------------
-- PERMISOS GENERALES
-- --------------------------------------------------------------------------

-- GRANT permite que los roles ejecuten ciertas operaciones sobre la tabla.
-- Después, RLS decidirá qué filas concretas pueden leer o modificar.
GRANT SELECT
ON avisos_rls
TO anon, authenticated;

GRANT INSERT, UPDATE, DELETE
ON avisos_rls
TO authenticated;

-- El rol authenticated necesita usar la secuencia para insertar un id.
GRANT USAGE, SELECT
ON SEQUENCE avisos_rls_id_aviso_seq
TO authenticated;


-- Como RLS todavía no está activado, esta consulta administrativa muestra
-- los tres avisos.
SELECT *
FROM avisos_rls
ORDER BY id_aviso;
