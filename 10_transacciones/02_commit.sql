-- COMMIT confirma de forma permanente la transacción.

BEGIN;

UPDATE cuentas_laboratorio
SET saldo = saldo - 50
WHERE titular = 'Ana';

UPDATE cuentas_laboratorio
SET saldo = saldo + 50
WHERE titular = 'Luis';

COMMIT;

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
