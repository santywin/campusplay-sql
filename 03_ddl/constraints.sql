-- DDL: constraints de ejemplo
CREATE TABLE inscripciones_clubes (
    id_inscripcion SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    id_club INT NOT NULL REFERENCES clubes(id_club),
    fecha_inscripcion DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE(id_estudiante, id_club)
);
