-- ROLLBACK deshace todos los cambios realizados desde BEGIN.

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;

BEGIN;

UPDATE cuentas_laboratorio
SET saldo = saldo - 100
WHERE titular = 'Ana';

UPDATE cuentas_laboratorio
SET saldo = saldo + 100
WHERE titular = 'Luis';

-- Observe los cambios temporales.
SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;

-- Deshacer la transferencia.
ROLLBACK;

-- Los saldos regresan a sus valores iniciales.
SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
