-- ============================================================================
-- CAMPUSPLAY SQL - ACTIVAR RLS Y CREAR POLÍTICAS
-- Archivo: 01_activar_rls_y_politicas.sql
--
-- OBJETIVO:
-- Controlar qué filas puede consultar o modificar cada rol.
--
-- DIFERENCIA IMPORTANTE:
-- - GRANT concede permiso para una operación sobre la tabla.
-- - RLS determina qué filas puede afectar esa operación.
--
-- Una operación necesita ambas cosas:
-- permiso sobre la tabla + una política RLS válida.
-- ============================================================================


-- Activar seguridad a nivel de fila.
ALTER TABLE avisos_rls ENABLE ROW LEVEL SECURITY;


-- Eliminar políticas anteriores para poder repetir la práctica.
DROP POLICY IF EXISTS anon_lee_publicados
ON avisos_rls;

DROP POLICY IF EXISTS autenticados_lee_todos
ON avisos_rls;

DROP POLICY IF EXISTS autenticados_insertan
ON avisos_rls;

DROP POLICY IF EXISTS autenticados_actualizan
ON avisos_rls;


-- --------------------------------------------------------------------------
-- POLÍTICA 1: EL PÚBLICO LEE SOLO AVISOS PUBLICADOS
-- --------------------------------------------------------------------------

-- FOR SELECT aplica a consultas.
-- TO anon indica el rol.
-- USING define qué filas son visibles.
CREATE POLICY anon_lee_publicados
ON avisos_rls
FOR SELECT
TO anon
USING (publicado = TRUE);


-- --------------------------------------------------------------------------
-- POLÍTICA 2: LOS AUTENTICADOS LEEN TODOS LOS AVISOS
-- --------------------------------------------------------------------------

-- USING (TRUE) significa que todas las filas cumplen la condición.
CREATE POLICY autenticados_lee_todos
ON avisos_rls
FOR SELECT
TO authenticated
USING (TRUE);


-- --------------------------------------------------------------------------
-- POLÍTICA 3: LOS AUTENTICADOS PUEDEN INSERTAR
-- --------------------------------------------------------------------------

-- WITH CHECK valida los datos nuevos que se desean insertar.
CREATE POLICY autenticados_insertan
ON avisos_rls
FOR INSERT
TO authenticated
WITH CHECK (TRUE);


-- --------------------------------------------------------------------------
-- POLÍTICA 4: LOS AUTENTICADOS PUEDEN ACTUALIZAR
-- --------------------------------------------------------------------------

-- USING determina qué filas existentes se pueden seleccionar para actualizar.
-- WITH CHECK valida cómo puede quedar la fila después del cambio.
CREATE POLICY autenticados_actualizan
ON avisos_rls
FOR UPDATE
TO authenticated
USING (TRUE)
WITH CHECK (TRUE);


-- No creamos una política DELETE.
-- Aunque authenticated recibió GRANT DELETE, RLS bloqueará la eliminación.


-- --------------------------------------------------------------------------
-- REVISAR LAS POLÍTICAS CREADAS
-- --------------------------------------------------------------------------

SELECT
    policyname,
    roles,
    cmd,
    qual,
    with_check
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename = 'avisos_rls'
ORDER BY policyname;
