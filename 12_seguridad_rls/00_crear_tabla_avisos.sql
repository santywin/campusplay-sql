DROP TABLE IF EXISTS avisos_rls;

CREATE TABLE avisos_rls (
    id_aviso SERIAL PRIMARY KEY,
    titulo VARCHAR(120) NOT NULL,
    contenido TEXT NOT NULL,
    publicado BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_creacion TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO avisos_rls (titulo, contenido, publicado) VALUES
('Inicio de clases', 'Las clases comienzan el lunes.', TRUE),
('Mantenimiento interno', 'Aviso visible únicamente para usuarios autenticados.', FALSE),
('Jornada académica', 'Inscripciones abiertas.', TRUE);

-- Permisos generales. RLS decidirá qué filas pueden verse.
GRANT SELECT ON avisos_rls TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON avisos_rls TO authenticated;
GRANT USAGE, SELECT ON SEQUENCE avisos_rls_id_aviso_seq TO authenticated;

SELECT * FROM avisos_rls ORDER BY id_aviso;
