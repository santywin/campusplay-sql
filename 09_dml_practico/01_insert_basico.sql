-- INSERT: agregar nuevos registros.

-- 1. Insertar un registro indicando las columnas.
INSERT INTO clubes (nombre, tipo)
VALUES ('Club SQL', 'Académico')
RETURNING *;

-- 2. Insertar varios registros en una sola sentencia.
INSERT INTO clubes (nombre, tipo, activo) VALUES
('Club de Inteligencia Artificial', 'Tecnológico', TRUE),
('Club de Ajedrez', 'Deportivo', TRUE)
RETURNING *;

-- 3. Verificar los resultados.
SELECT *
FROM clubes
ORDER BY id_club;
