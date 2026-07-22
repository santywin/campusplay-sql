-- SOLUCIÓN SUGERIDA: transferencia segura.

BEGIN;
UPDATE cuentas_laboratorio SET saldo = saldo - 75 WHERE titular = 'Ana';
UPDATE cuentas_laboratorio SET saldo = saldo + 75 WHERE titular = 'Luis';
COMMIT;

BEGIN;
UPDATE cuentas_laboratorio SET saldo = saldo - 40 WHERE titular = 'Luis';
UPDATE cuentas_laboratorio SET saldo = saldo + 40 WHERE titular = 'Ana';
ROLLBACK;

BEGIN;
INSERT INTO cuentas_laboratorio (titular, saldo) VALUES ('Pedro', 150);
SAVEPOINT cuenta_creada;
UPDATE cuentas_laboratorio SET saldo = 10 WHERE titular = 'Pedro';
ROLLBACK TO SAVEPOINT cuenta_creada;
COMMIT;

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
