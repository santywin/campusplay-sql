-- ============================================================================
-- CAMPUSPLAY SQL - ACTIVAR RLS Y CREAR POLÍTICAS
-- Archivo: 01_activar_rls_y_politicas.sql
-- ============================================================================

ALTER TABLE public.avisos_rls ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS anon_lee_publicados ON public.avisos_rls;
DROP POLICY IF EXISTS autenticados_lee_todos ON public.avisos_rls;
DROP POLICY IF EXISTS autenticados_insertan ON public.avisos_rls;
DROP POLICY IF EXISTS autenticados_actualizan ON public.avisos_rls;
DROP POLICY IF EXISTS autenticados_eliminan ON public.avisos_rls;

CREATE POLICY anon_lee_publicados
ON public.avisos_rls
FOR SELECT
TO anon
USING (publicado = TRUE);

CREATE POLICY autenticados_lee_todos
ON public.avisos_rls
FOR SELECT
TO authenticated
USING (TRUE);

CREATE POLICY autenticados_insertan
ON public.avisos_rls
FOR INSERT
TO authenticated
WITH CHECK (TRUE);

CREATE POLICY autenticados_actualizan
ON public.avisos_rls
FOR UPDATE
TO authenticated
USING (TRUE)
WITH CHECK (TRUE);

-- Deliberadamente no se crea una política DELETE.
-- Aunque authenticated tiene GRANT DELETE, la operación no encontrará filas
-- autorizadas y normalmente mostrará DELETE 0, no un error de sintaxis.

SELECT
    schemaname,
    tablename,
    policyname,
    roles,
    cmd,
    qual,
    with_check
FROM pg_catalog.pg_policies
WHERE schemaname = 'public'
  AND tablename = 'avisos_rls'
ORDER BY policyname;
