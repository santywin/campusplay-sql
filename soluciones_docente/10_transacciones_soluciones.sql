-- ============================================================================
-- SOLUCIONES SUGERIDAS - TRANSACCIONES
-- Archivo exclusivo para el docente.
-- ============================================================================


-- Transferencia 1: se confirma con COMMIT.
BEGIN;

UPDATE cuentas_laboratorio
SET saldo = saldo - 75
WHERE titular = 'Ana';

UPDATE cuentas_laboratorio
SET saldo = saldo + 75
WHERE titular = 'Luis';

COMMIT;


-- Transferencia 2: se deshace con ROLLBACK.
BEGIN;

UPDATE cuentas_laboratorio
SET saldo = saldo - 40
WHERE titular = 'Luis';

UPDATE cuentas_laboratorio
SET saldo = saldo + 40
WHERE titular = 'Ana';

-- Se podrían observar los saldos aquí.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;

ROLLBACK;


-- SAVEPOINT: conservar INSERT y deshacer únicamente UPDATE.
BEGIN;

INSERT INTO cuentas_laboratorio (titular, saldo)
VALUES ('Pedro', 150);

SAVEPOINT cuenta_creada;

UPDATE cuentas_laboratorio
SET saldo = 10
WHERE titular = 'Pedro';

ROLLBACK TO SAVEPOINT cuenta_creada;

COMMIT;


-- Resultado final.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;
