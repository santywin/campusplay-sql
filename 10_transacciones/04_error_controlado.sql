-- ============================================================================
-- CAMPUSPLAY SQL - ERROR CONTROLADO EN UNA TRANSACCIÓN
-- Archivo: 04_error_controlado.sql
-- ============================================================================
-- La restricción CHECK (saldo >= 0) impide saldos negativos.

-- PARTE 1: transferencia válida.
BEGIN;

UPDATE public.cuentas_laboratorio
SET saldo = saldo - 20
WHERE titular = 'Ana';

UPDATE public.cuentas_laboratorio
SET saldo = saldo + 20
WHERE titular = 'Luis';

COMMIT;

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;

-- PARTE 2: demostración opcional de error.
-- 1. Ejecute primero 05_reiniciar_cuentas.sql.
-- 2. Ejecute BEGIN y el UPDATE siguiente.
-- 3. PostgreSQL rechazará el saldo negativo.
-- 4. Después del error, ejecute ROLLBACK en una nueva ejecución para cerrar
--    la transacción fallida.
--
-- BEGIN;
--
-- UPDATE public.cuentas_laboratorio
-- SET saldo = saldo - 1000
-- WHERE titular = 'Ana';
--
-- ROLLBACK;
