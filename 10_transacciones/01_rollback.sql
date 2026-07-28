-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON ROLLBACK
-- Archivo: 01_rollback.sql
-- ============================================================================

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;

BEGIN;

UPDATE public.cuentas_laboratorio
SET saldo = saldo - 100
WHERE titular = 'Ana';

UPDATE public.cuentas_laboratorio
SET saldo = saldo + 100
WHERE titular = 'Luis';

-- Valores temporales dentro de la transacción.
SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;

ROLLBACK;

-- Deben regresar Ana = 500 y Luis = 300.
SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;
