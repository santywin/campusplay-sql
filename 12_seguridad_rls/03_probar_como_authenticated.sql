-- ============================================================================
-- CAMPUSPLAY SQL - PRUEBA COMO AUTHENTICATED
-- Archivo: 03_probar_como_authenticated.sql
-- ============================================================================

BEGIN;
SET LOCAL ROLE authenticated;

-- 1. Puede leer avisos públicos y privados.
SELECT
    id_aviso,
    titulo,
    publicado
FROM public.avisos_rls
ORDER BY id_aviso;

-- 2. Puede insertar.
INSERT INTO public.avisos_rls (titulo, contenido, publicado)
VALUES ('Aviso temporal', 'Creado durante la práctica.', FALSE)
RETURNING *;

-- 3. Puede actualizar.
UPDATE public.avisos_rls
SET publicado = TRUE
WHERE titulo = 'Aviso temporal'
RETURNING *;

-- 4. No existe política DELETE. La sentencia es válida, pero RLS no autoriza
-- ninguna fila para esta operación. El resultado esperado es DELETE 0 y
-- RETURNING no muestra registros.
DELETE FROM public.avisos_rls
WHERE titulo = 'Aviso temporal'
RETURNING *;

-- Deshacer INSERT y UPDATE para repetir la práctica.
ROLLBACK;
