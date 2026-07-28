-- ============================================================================
-- CAMPUSPLAY SQL - INSERT BÁSICO
-- Archivo: 01_insert_basico.sql
-- Requisito: ejecutar primero 00_preparar_laboratorio.sql
-- ============================================================================

-- EJEMPLO 1: insertar una fila.
INSERT INTO public.clubes_dml (nombre, tipo)
VALUES ('Club SQL', 'Académico')
RETURNING *;

-- EJEMPLO 2: insertar varias filas y definir explícitamente activo.
INSERT INTO public.clubes_dml (nombre, tipo, activo) VALUES
('Club de Inteligencia Artificial', 'Tecnológico', TRUE),
('Club de Ajedrez', 'Deportivo', TRUE)
RETURNING *;

-- Verificar todos los registros.
SELECT
    id_club,
    nombre,
    tipo,
    fecha_creacion,
    activo
FROM public.clubes_dml
ORDER BY id_club;

-- RESULTADO ESPERADO:
-- Los tres clubes iniciales más los tres insertados en este archivo.
-- Si vuelve a ejecutar este archivo sin reiniciar, UNIQUE impedirá duplicados.
