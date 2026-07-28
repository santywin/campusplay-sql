-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON SAVEPOINT
-- Archivo: 03_savepoint.sql
-- Antes de repetir el ejemplo, ejecute 05_reiniciar_cuentas.sql.
-- ============================================================================

BEGIN;

INSERT INTO public.cuentas_laboratorio (titular, saldo)
VALUES ('María', 200.00);

SAVEPOINT despues_de_insertar;

UPDATE public.cuentas_laboratorio
SET saldo = 0
WHERE titular = 'María';

-- Muestra temporalmente saldo = 0.
SELECT *
FROM public.cuentas_laboratorio
WHERE titular = 'María';

-- Deshace únicamente el UPDATE, no el INSERT.
ROLLBACK TO SAVEPOINT despues_de_insertar;

COMMIT;

-- María debe existir con saldo = 200.
SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;
