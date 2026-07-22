-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON SAVEPOINT
-- Archivo: 03_savepoint.sql
--
-- OBJETIVO:
-- Aprender a deshacer solo una parte de una transacción.
--
-- IDEA CENTRAL:
-- SAVEPOINT crea un punto intermedio.
-- ROLLBACK TO SAVEPOINT regresa hasta ese punto sin cancelar toda la
-- transacción.
-- ============================================================================


BEGIN;


-- Primera operación: crear una nueva cuenta.
INSERT INTO cuentas_laboratorio (titular, saldo)
VALUES ('María', 200.00);


-- Crear un punto de recuperación después del INSERT.
SAVEPOINT despues_de_insertar;


-- Segunda operación: cambiar temporalmente el saldo.
UPDATE cuentas_laboratorio
SET saldo = 0
WHERE titular = 'María';


-- Observar el saldo temporal antes de deshacerlo.
SELECT *
FROM cuentas_laboratorio
WHERE titular = 'María';


-- Deshacer únicamente las operaciones posteriores al SAVEPOINT.
-- El UPDATE se cancela, pero el INSERT se conserva.
ROLLBACK TO SAVEPOINT despues_de_insertar;


-- Confirmar la transacción.
COMMIT;


-- María debe existir y conservar el saldo inicial de 200.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;
