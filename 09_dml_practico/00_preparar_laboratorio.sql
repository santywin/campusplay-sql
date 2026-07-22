-- CampusPlay - Preparación del laboratorio DML
-- Compatible con Supabase / PostgreSQL.

CREATE TABLE IF NOT EXISTS clubes (
    id_club SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    fecha_creacion DATE DEFAULT CURRENT_DATE,
    activo BOOLEAN DEFAULT TRUE
);

TRUNCATE TABLE clubes RESTART IDENTITY;

INSERT INTO clubes (nombre, tipo) VALUES
('Club de Programación', 'Académico'),
('Club de Robótica', 'Tecnológico'),
('Club de Fútbol', 'Deportivo');

SELECT * FROM clubes ORDER BY id_club;
