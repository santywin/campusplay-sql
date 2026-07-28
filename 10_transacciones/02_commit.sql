-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON COMMIT
-- Archivo: 02_commit.sql
-- Antes de repetir el ejemplo, ejecute 05_reiniciar_cuentas.sql.
-- ============================================================================

BEGIN;

UPDATE public.cuentas_laboratorio
SET saldo = saldo - 50
WHERE titular = 'Ana';

UPDATE public.cuentas_laboratorio
SET saldo = saldo + 50
WHERE titular = 'Luis';

COMMIT;

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;

-- Si partió de los valores iniciales: Ana = 450 y Luis = 350.
