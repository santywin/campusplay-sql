ALTER TABLE avisos_rls ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS anon_lee_publicados ON avisos_rls;
DROP POLICY IF EXISTS autenticados_lee_todos ON avisos_rls;
DROP POLICY IF EXISTS autenticados_insertan ON avisos_rls;
DROP POLICY IF EXISTS autenticados_actualizan ON avisos_rls;

-- El usuario público solamente puede ver avisos publicados.
CREATE POLICY anon_lee_publicados
ON avisos_rls
FOR SELECT
TO anon
USING (publicado = TRUE);

-- Un usuario autenticado puede consultar todos los avisos.
CREATE POLICY autenticados_lee_todos
ON avisos_rls
FOR SELECT
TO authenticated
USING (TRUE);

-- Un usuario autenticado puede insertar.
CREATE POLICY autenticados_insertan
ON avisos_rls
FOR INSERT
TO authenticated
WITH CHECK (TRUE);

-- Un usuario autenticado puede actualizar.
CREATE POLICY autenticados_actualizan
ON avisos_rls
FOR UPDATE
TO authenticated
USING (TRUE)
WITH CHECK (TRUE);

-- No se crea política DELETE: el rol authenticated no podrá eliminar filas mediante RLS.

SELECT policyname, roles, cmd, qual, with_check
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename = 'avisos_rls'
ORDER BY policyname;
